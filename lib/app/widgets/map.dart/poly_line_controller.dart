import 'package:dio/dio.dart' as dio;
import 'package:flutter/services.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:get/get.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

class PolylineController extends GetxController {
  final String? driverLocation; // Format: "lat,lng"
  final String? pickupLocation; // Format: "lat,lng"
  final String? destinationLocation;
  PolylineController({
    this.driverLocation,
    this.pickupLocation,
    this.destinationLocation,
  });
  MaplibreMapController? mapController;
  Rx<LatLng?> pickupLatLng = Rx<LatLng?>(null);
  Rx<LatLng?> destinationLatLng = Rx<LatLng?>(null);
  Rx<Set<LatLng>> markers = Rx<Set<LatLng>>({});
  List<LatLng> routePoints =
      []; // Initialize as empty list to prevent null errors.

  static const String apiKey =
      "bkoi_d8fcc8182236991aab7c9b7ad43d8696f8fc2c0069fa05d395f0c732710498b2"; // Replace with your API Key
  static const String styleId = "osm-liberty"; // Barikoi map style
  String mapUrl =
      "https://map.barikoi.com/styles/$styleId/style.json?key=$apiKey";
  SymbolOptions? symbolOptionsPickup;
  SymbolOptions? symbolOptionsDestination;
  @override
  void onInit() {
    super.onInit();
    _initializeMap();
  }

  void _initializeMap() async {
    if (pickupLocation != null && destinationLocation != null) {
      await fetchRoute();
    }
  }

  Future<void> fetchRoute() async {
    List<String> pickup = pickupLocation!.split(",");
    List<String> destination = destinationLocation!.split(",");

    pickupLatLng.value =
        LatLng(double.parse(pickup[0]), double.parse(pickup[1]));
    destinationLatLng.value =
        LatLng(double.parse(destination[0]), double.parse(destination[1]));

    String url =
        "https://barikoi.xyz/v1/api/route/$apiKey/${pickupLatLng.value!.longitude},${pickupLatLng.value!.latitude};${destinationLatLng.value!.longitude},${destinationLatLng.value!.latitude}";

    try {
      dio.Response response = await dio.Dio().get(url);

      if (response.statusCode == 200) {
        List<LatLng> polylinePoints =
            parseRoute(response.data as Map<String, dynamic>);

        routePoints = polylinePoints;
        markers.value.add(pickupLatLng.value!);
        markers.value.add(destinationLatLng.value!);

        if (routePoints.isNotEmpty) {
          drawPolyline();
        }
      }
    } catch (e) {
      Get.showSnackbar(GetSnackBar(
        title: "Error",
        message: e.toString(),
        duration: const Duration(seconds: 2),
      ));
    }
  }

  List<LatLng> parseRoute(Map<String, dynamic> data) {
    List<LatLng> polylinePoints = [];
    List<dynamic> routes = data['routes'];

    if (routes.isNotEmpty) {
      String encodedPolyline = routes[0]['geometry'];
      PolylinePoints polylinePointsDecoder = PolylinePoints();
      List<PointLatLng> decodedPoints =
          polylinePointsDecoder.decodePolyline(encodedPolyline);

      for (var point in decodedPoints) {
        polylinePoints.add(LatLng(point.latitude, point.longitude));
      }
    }
    return polylinePoints;
  }

  Future<void> addImageFromAsset(String name, String assetName) async {
    final ByteData bytes = await rootBundle.load(assetName);
    final Uint8List list = bytes.buffer.asUint8List();
    return mapController!.addImage(name, list);
  }

  void addMarkers(LatLng? pickupLatLng, LatLng? destinationLatLng) {
    if (pickupLatLng != null && destinationLatLng != null) {
      mapController?.addSymbol(SymbolOptions(
        geometry: pickupLatLng,
        iconImage: "marker-15",
        iconSize: 2.0,
        textField: "Source",
        textOffset: const Offset(0, 1.5),
        textSize: 12.0,
      ));

      mapController?.addSymbol(SymbolOptions(
        geometry: destinationLatLng,
        iconImage: "marker-15",
        iconSize: 2.0,
        textField: "Destination",
        textOffset: const Offset(0, 1.5),
        textSize: 12.0,
      ));
    }
  }

  void drawPolyline() {
    if (routePoints.isNotEmpty) {
      mapController?.addLine(
        LineOptions(
          geometry: routePoints,
          lineColor: "#ff0000",
          lineWidth: 5.0,
          lineOpacity: 0.8,
        ),
      );
    }
  }
}
