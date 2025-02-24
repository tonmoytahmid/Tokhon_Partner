import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ridedriver/app/widgets/locationpicker/picker_controller.dart';

class LocationPickerPage extends StatelessWidget {
  const LocationPickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LocationPickerController controller =
        Get.put(LocationPickerController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Location Picker"),
      ),
      body: Stack(
        children: [
          Obx(() => GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: controller.selectedLocation.value,
                  zoom: 14,
                ),
                markers: {
                  Marker(
                    markerId: MarkerId('selectedLocation'),
                    position: controller.selectedLocation.value,
                    draggable: true,
                    onDragEnd: (newPosition) {
                      controller.animateToLocation(newPosition);
                    },
                    icon: BitmapDescriptor.defaultMarkerWithHue(
                        BitmapDescriptor.hueAzure),
                  )
                },
                onMapCreated: (GoogleMapController mapController) {
                  controller.mapController = mapController;
                  controller.fetchAddressFromCoordinates(
                      controller.selectedLocation.value);
                },
                onTap: (LatLng latLng) {
                  controller.animateToLocation(latLng);
                },
              )),
          Positioned(
            top: 10,
            left: 10,
            right: 10,
            child: TypeAheadField<Place>(
              suggestionsCallback: (search) =>
                  controller.fetchPlaceSuggestions(search),
              itemBuilder: (context, place) {
                return ListTile(
                  leading: Icon(Icons.place_outlined),
                  title: Text(place.name),
                );
              },
              onSelected: (place) async {
                await controller.selectPlace(place);
              },
            ),
          ),
          Positioned(
            bottom: 20,
            left: 10,
            right: 10,
            child: Obx(() => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: controller.isFetchingAddress.value
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(width: 10),
                              Text("ঠিকানা আনছি..."),
                            ],
                          )
                        : Text(
                            controller.selectedAddress.value,
                            style: TextStyle(fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                  ),
                )),
          ),
          Obx(() => controller.isLoading.value
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : SizedBox.shrink()),
        ],
      ),
    );
  }
}
