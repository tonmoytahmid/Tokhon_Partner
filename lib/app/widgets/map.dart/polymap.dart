import 'dart:math';

import 'package:animated_marker/animated_marker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/widgets/map.dart/poly_line_controller.dart';

import 'map_controller.dart';
import 'dart:typed_data';

import 'package:animated_marker/animated_marker.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:get/get.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import 'map_controller.dart';

// cla
// class PolyMap extends StatelessWidget {
//   const PolyMap(
//       {super.key,
//       this.driverLocation,
//       this.pickupLocation,
//       this.destination,
//       this.polyLineBuild});
//   final String? driverLocation;
//   final String? pickupLocation;
//   final String? destination;
//   final bool? polyLineBuild;

//   @override
//   Widget build(BuildContext context) {
//     final PolyMapController controller = Get.put(PolyMapController());
//     controller.initializeLocations(
//         driverLocation, pickupLocation, destination, polyLineBuild ?? true);

//     return GetBuilder<PolyMapController>(
//       builder: (_) {
//         return AnimatedMarker(
//             animatedMarkers: controller.animatedMarkers,
//             curve: Curves.ease,
//             //  mapId: controller.controller.future.then<int>((value) => value.mapId),
//             staticMarkers: controller.markers,
//             builder: (BuildContext context, Set<Marker> animatedMarkers) {
//               return GoogleMap(
//                 // liteModeEnabled: true,
//                 // cameraTargetBounds: CameraTargetBounds.unbounded,
//                 initialCameraPosition: CameraPosition(
//                     target: LatLng(
//                         controller.driverLatitude ?? controller.pickupLatitude!,
//                         controller.driverLongitude ??
//                             controller.pickupLongitude!),
//                     zoom: 15),
//                 myLocationEnabled: true,
//                 tiltGesturesEnabled: true,
//                 myLocationButtonEnabled: true,
//                 compassEnabled: true,
//                 scrollGesturesEnabled: true,
//                 zoomGesturesEnabled: true,
//                 onMapCreated: (GoogleMapController mapController) async {
//                   controller.mapController = mapController;
//                   await controller.zoomToFitMarkers();
//                 },
//                 markers: animatedMarkers,
//                 polylines: controller.polylines,
//               );
//             });
//       },
//     );
//   }
// }
class PolyMap extends StatelessWidget {
  const PolyMap({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<PolylineController>(builder: (controller) {
      return Scaffold(
        body: MaplibreMap(
          initialCameraPosition: CameraPosition(
            target: controller.pickupLatLng.value!,
            zoom: 13,
          ),
          styleString: controller.mapUrl,
          onMapCreated: (MaplibreMapController mapController) {
            controller.mapController = mapController;
            if (controller.routePoints.isNotEmpty) {
              //  addMarkers(pickupLatLng, destinationLatLng);
            }
          },
          onStyleLoadedCallback: () {
            controller
                .addImageFromAsset("custom-marker", "assets/icon/marker.png")
                .then((value) {
              if (controller.pickupLatLng.value != null &&
                  controller.destinationLatLng.value != null) {
                controller.symbolOptionsPickup = SymbolOptions(
                  geometry: controller.pickupLatLng.value,
                  iconImage: "custom-marker",
                  iconSize: 0.2,
                  textField: "Pickup",
                  textSize: 14.0,
                  textOffset: Offset(0, 1.5),
                  textAnchor: 'top',
                  textColor: '#000000',
                );

                controller.symbolOptionsDestination = SymbolOptions(
                  geometry: controller.destinationLatLng.value,
                  iconImage: "custom-marker",
                  iconSize: 0.2,
                  textField: "Destination",
                  textSize: 14.0,
                  textOffset: Offset(0, 1.5),
                  textAnchor: 'top',
                  textColor: '#000000',
                );

                if (controller.mapController != null) {
                  controller.mapController
                      ?.addSymbol(controller.symbolOptionsPickup!);
                  controller.mapController
                      ?.addSymbol(controller.symbolOptionsDestination!);
                }
              }
            });
          },
        ),
      );
    });
  }
}
