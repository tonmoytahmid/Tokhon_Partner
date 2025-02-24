import 'package:animated_marker/animated_marker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'map_controller.dart';

class PolyMap extends StatelessWidget {
  const PolyMap(
      {super.key,
      this.driverLocation,
      this.pickupLocation,
      this.destination,
      this.polyLineBuild});
  final String? driverLocation;
  final String? pickupLocation;
  final String? destination;
  final bool? polyLineBuild;

  @override
  Widget build(BuildContext context) {
    final PolyMapController controller = Get.put(PolyMapController());
    controller.initializeLocations(
        driverLocation, pickupLocation, destination, polyLineBuild ?? true);

    return GetBuilder<PolyMapController>(
      builder: (_) {
        return AnimatedMarker(
            animatedMarkers: controller.animatedMarkers,
            curve: Curves.ease,
            //  mapId: controller.controller.future.then<int>((value) => value.mapId),
            staticMarkers: controller.markers,
            builder: (BuildContext context, Set<Marker> animatedMarkers) {
              return GoogleMap(
                // liteModeEnabled: true,
                // cameraTargetBounds: CameraTargetBounds.unbounded,
                initialCameraPosition: CameraPosition(
                    target: LatLng(
                        controller.driverLatitude ?? controller.pickupLatitude!,
                        controller.driverLongitude ??
                            controller.pickupLongitude!),
                    zoom: 15),
                myLocationEnabled: true,
                tiltGesturesEnabled: true,
                myLocationButtonEnabled: true,
                compassEnabled: true,
                scrollGesturesEnabled: true,
                zoomGesturesEnabled: true,
                onMapCreated: (GoogleMapController mapController) async {
                  controller.mapController = mapController;
                  await controller.zoomToFitMarkers();
                },
                markers: animatedMarkers,
                polylines: controller.polylines,
              );
            });
      },
    );
  }
}
