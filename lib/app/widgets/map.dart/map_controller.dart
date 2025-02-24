import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart'
    as flutter_polyline_points;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ridedriver/app/Theme/colors.dart';
// ignore: implementation_imports

import '../../../const/const.dart';

class PolyMapController extends GetxController {
  final Completer<GoogleMapController> controller = Completer();
  GoogleMapController? mapController;

  double? driverLatitude, driverLongitude;
  double? pickupLatitude, pickupLongitude;
  double? destLatitude, destLongitude;
  var markers = <Marker>{}.obs;
  var animatedMarkers = <Marker>{}.obs;
  RxSet<Polyline> polylines = <Polyline>{}.obs;
  var polylineCoordinates = <LatLng>[].obs;
  flutter_polyline_points.PolylinePoints polylinePoints =
      flutter_polyline_points.PolylinePoints();
  String googleAPiKey = AppConst.mapApi;
  BitmapDescriptor? driverIcon;
  BitmapDescriptor? pickupIcon;
  BitmapDescriptor? destinationIcon;
  // void initializeLocations(
  //     String? driverLocation, String? pickupLoction, String? destination,
  //     [bool polyLineBuild = true]) {
  //   if (driverLocation != null) {
  //     var parts = driverLocation.split(',');
  //     driverLatitude = double.parse(parts[0]);
  //     driverLongitude = double.parse(parts[1]);
  //   }
  //   if (pickupLoction != null) {
  //     var parts = pickupLoction.split(',');
  //     pickupLatitude = double.parse(parts[0]);
  //     pickupLongitude = double.parse(parts[1]);
  //   }
  //   if (destination != null) {
  //     var parts = destination.split(',');
  //     destLatitude = double.parse(parts[0]);
  //     destLongitude = double.parse(parts[1]);
  //   }
  //   _addCustomMarkers();

  //   if (polyLineBuild == true) {
  //     Future.delayed(const Duration(seconds: 5), () {
  //       _getPolyline();
  //       zoomToFitMarkers();
  //     });
  //   }
  // }
  void initializeLocations(
      String? driverLocation, String? pickupLocation, String? destination,
      [bool polyLineBuild = true]) {
    try {
      if (driverLocation != null && driverLocation.contains(',')) {
        var parts = driverLocation.split(',');
        driverLatitude = double.tryParse(parts[0]) ?? 0.0;
        driverLongitude = double.tryParse(parts[1]) ?? 0.0;
      }

      if (pickupLocation != null && pickupLocation.contains(',')) {
        var parts = pickupLocation.split(',');
        pickupLatitude = double.tryParse(parts[0]) ?? 0.0;
        pickupLongitude = double.tryParse(parts[1]) ?? 0.0;
      }

      if (destination != null && destination.contains(',')) {
        var parts = destination.split(',');
        destLatitude = double.tryParse(parts[0]) ?? 0.0;
        destLongitude = double.tryParse(parts[1]) ?? 0.0;
      }

      _addCustomMarkers();

      if (polyLineBuild) {
        Future.delayed(const Duration(seconds: 5), () {
          _getPolyline();
          zoomToFitMarkers();
        });
      }
    } catch (e) {
      debugPrint("Error in initializeLocations: $e");
    }
  }

  Future<void> zoomToFitMarkers() async {
    LatLngBounds bounds;

    if (driverLatitude != null &&
        driverLongitude != null &&
        destLatitude != null &&
        destLongitude != null) {
      LatLng driverLocation = LatLng(driverLatitude!, driverLongitude!);
      LatLng destLocation = LatLng(destLatitude!, destLongitude!);
      bounds = _calculateBounds(driverLocation, destLocation);
      debugPrint("driver & destination $bounds");
    } else if (pickupLatitude != null &&
        pickupLongitude != null &&
        destLatitude != null &&
        destLongitude != null) {
      LatLng pickupLocation = LatLng(pickupLatitude!, pickupLongitude!);
      LatLng destLocation = LatLng(destLatitude!, destLongitude!);
      bounds = _calculateBounds(pickupLocation, destLocation);
      debugPrint("destination & pickup $bounds");
    } else {
      debugPrint("No bounds to calculate");
      return;
    }
    debugPrint("Bounds: $bounds");
    await Future.delayed(const Duration(
        milliseconds: 500)); // Add delay to ensure mapController is initialized
    mapController?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
    Future.delayed(const Duration(seconds: 3), () {
      mapController?.moveCamera(CameraUpdate.scrollBy(0, 120));
    });

    update();
  }

  LatLngBounds _calculateBounds(LatLng point1, LatLng point2) {
    if (point1.latitude > point2.latitude &&
        point1.longitude > point2.longitude) {
      return LatLngBounds(southwest: point2, northeast: point1);
    } else if (point1.longitude > point2.longitude) {
      return LatLngBounds(
        southwest: LatLng(point1.latitude, point2.longitude),
        northeast: LatLng(point2.latitude, point1.longitude),
      );
    } else if (point1.latitude > point2.latitude) {
      return LatLngBounds(
        southwest: LatLng(point2.latitude, point1.longitude),
        northeast: LatLng(point1.latitude, point2.longitude),
      );
    } else {
      return LatLngBounds(southwest: point1, northeast: point2);
    }
  }

  Future<void> _addCustomMarkers() async {
    // Clear existing markers
    markers.clear();
    animatedMarkers.clear();
    if (driverLatitude != null && driverLongitude != null) {
      animatedMarkers.add(Marker(
          markerId: const MarkerId('my_location'),
          position: LatLng(driverLatitude!, driverLongitude!),
          icon: await BitmapDescriptor.asset(
              const ImageConfiguration(size: Size(50, 50)),
              "assets/icon/driver-pin.png"),
          infoWindow: const InfoWindow(title: 'Driver Location')));
    }
    if (pickupLatitude != null && pickupLongitude != null) {
      markers.add(Marker(
          markerId: const MarkerId('another_location'),
          position: LatLng(pickupLatitude!, pickupLongitude!),
          icon: await BitmapDescriptor.asset(
              const ImageConfiguration(size: Size(50, 50)),
              "assets/icon/user-pin.png"),
          infoWindow: const InfoWindow(title: 'pickup location')));
    }
    if (destLatitude != null && destLongitude != null) {
      debugPrint("destination $destLatitude & $destLongitude");
      markers.add(Marker(
          markerId: const MarkerId('destination'),
          position: LatLng(destLatitude!, destLongitude!),
          icon: await BitmapDescriptor.asset(
              const ImageConfiguration(size: Size(50, 50)),
              "assets/icon/destination.png"),
          infoWindow: const InfoWindow(title: 'Destination')));
    }
    update();
  }

  void _addPolyLine() {
    debugPrint("Polyline coordinates");

    Polyline polyline = Polyline(
      polylineId: const PolylineId('polyline_id'),
      color: secondaryColor,
      width: 5,
      points: polylineCoordinates,
    );
    polylines.add(polyline);
    debugPrint("Polyline added to polylines");
    update();
  }

  void _getPolyline() async {
    // Check if pickup point is empty
    if (pickupLatitude == null || pickupLongitude == null) return;
    debugPrint("Getting polyline.");
    flutter_polyline_points.PointLatLng? origin;
    flutter_polyline_points.PointLatLng? destination;
    List<flutter_polyline_points.PolylineWayPoint> wayPoints = [];

    // Case 1: Pickup and Destination are available, but Driver is not available
    if ((pickupLatitude != null && pickupLongitude != null) &&
        (destLatitude != null && destLongitude != null) &&
        (driverLatitude == null || driverLongitude == null)) {
      origin = flutter_polyline_points.PointLatLng(
          pickupLatitude!, pickupLongitude!);
      destination =
          flutter_polyline_points.PointLatLng(destLatitude!, destLongitude!);
    }

    // Case 2: Driver, Pickup, and Destination are all available
    else if ((driverLatitude != null && driverLongitude != null) &&
        (pickupLatitude != null && pickupLongitude != null) &&
        (destLatitude != null && destLongitude != null)) {
      origin = flutter_polyline_points.PointLatLng(
          driverLatitude!, driverLongitude!);
      destination =
          flutter_polyline_points.PointLatLng(destLatitude!, destLongitude!);
      wayPoints.add(flutter_polyline_points.PolylineWayPoint(
          location: "$pickupLatitude,$pickupLongitude"));
    }

    // If neither case is applicable, return
    else {
      return;
    }

    flutter_polyline_points.PolylineResult result =
        await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: googleAPiKey,
      request: flutter_polyline_points.PolylineRequest(
        origin: origin,
        destination: destination,
        mode: flutter_polyline_points.TravelMode.driving,
        wayPoints: wayPoints,
      ),
    );

    if (result.points.isNotEmpty) {
      polylineCoordinates.clear();
      for (var point in result.points) {
        polylineCoordinates.add(LatLng(point.latitude, point.longitude));
      }
      _addPolyLine();
    }
  }

  void updateUI() {
    update();
  }
}
