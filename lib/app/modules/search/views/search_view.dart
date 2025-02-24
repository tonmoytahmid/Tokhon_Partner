import 'dart:io';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:omni_datetime_picker/omni_datetime_picker.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/model/services_model.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';
import 'package:ridedriver/const/const.dart';
import 'package:ridedriver/app/widgets/custom_text_field.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import '../../../model/service_vehicle_model.dart';
import '../controllers/search_controller.dart';
import 'widgets/city_type.dart';

class SearchView extends GetView<SearchRideController> {
  const SearchView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(SearchRideController());

    Service service = Get.arguments["service"];
    ServiceVehicle? vehicle;
    // get the page type. there was three type of page . share-ride, rental, parcel
    // rental is for rent a vehicle, parcel is for parcel delivery, share-ride is for share ride
    String page = service.type;

    controller.serviceId = service.id;
    controller.serviceType = service.type;
    // if driver mode is on then it means driver is creating a share ride & driverVehicle is the vehicle that driver is using
    // if driver mode is off then it means user is searching for a ride that can be share ride, rental or parcel

    controller.driverVehicle = Get.arguments["driverVehicle"];
    debugPrint("driverVehicle ${controller.driverVehicle!.toJson()}");

// driver creating share ride
    bool shareRideCreating = page == "share-ride";
    // share ride searching
    bool isShareRideSearching = page == "share-ride";
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackAppBar(),
              const SizedBox(
                height: 25,
              ),
              Text(
                page == "share-ride"
                    ? "Add A Ride"
                    : page == "rental"
                        ? "Find A Ride"
                        : page == "parcel"
                            ? "Find A Ride for Parcel"
                            : "Find A Ride",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(
                height: 22,
              ),
              Text(
                page == "parcel"
                    ? "Where you want to send"
                    : "Where are you going?",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(
                height: 22,
              ),
              CustomTextField(
                  textController: controller.fromController,
                  readOnly: true,
                  text: "From",
                  onPress: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => PlacePicker(
                    //       apiKey: Platform.isAndroid
                    //           ? AppConst.mapApi
                    //           : AppConst.mapApi,
                    //       onPlacePicked: (result) {
                    //         if (result.geometry != null) {
                    //           controller.fromController.text =
                    //               result.formattedAddress ?? "";
                    //           controller.setPickupAndDestination(pickup: {
                    //             "latitude": result.geometry!.location.lat,
                    //             "longitude": result.geometry!.location.lng,
                    //           });
                    //         }
                    //         Get.back();
                    //       },
                    //       initialPosition: const LatLng(23.7966732, 90.423296),
                    //       useCurrentLocation: true,
                    //       resizeToAvoidBottomInset:
                    //           false, // only works in page mode, less flickery, remove if wrong offsets
                    //     ),
                    //   ),
                    // );
                  }),
              const SizedBox(
                height: 16,
              ),
              CustomTextField(
                textController: controller.toController,
                readOnly: true,
                text: "To",
                onPress: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => PlacePicker(
                  //       apiKey: Platform.isAndroid
                  //           ? AppConst.mapApi
                  //           : AppConst.mapApi,
                  //       onPlacePicked: (result) {
                  //         if (result.geometry != null) {
                  //           controller.toController.text =
                  //               result.formattedAddress ?? "";
                  //           controller.setPickupAndDestination(dest: {
                  //             "latitude": result.geometry!.location.lat,
                  //             "longitude": result.geometry!.location.lng,
                  //           });
                  //         }
                  //         Get.back();
                  //       },
                  //       initialPosition: const LatLng(23.7966732, 90.423296),
                  //       useCurrentLocation: true,
                  //       resizeToAvoidBottomInset: false,
                  //     ),
                  //   ),
                  // );
                },
              ),
              const SizedBox(
                height: 22,
              ),
              Visibility(
                  visible: false,
                  // !isShareRideSearching,
                  child: CustomTextField(
                    keyboardType: TextInputType.number,
                    text: shareRideCreating ? "Per seat price" : "Fare",
                    textController: controller.fareController,
                    icon: const Icon(Icons.attach_money),
                  )),
              const SizedBox(
                height: 16,
              ),
              Visibility(
                visible: vehicle != null ? vehicle.outsideCity : false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Ride Type",
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(
                      height: 16,
                    ),
                    const CityTypeButton(),
                  ],
                ),
              ),
              Visibility(
                visible: isShareRideSearching || shareRideCreating,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 16,
                    ),
                    Text("When",
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomTextField(
                      textController: controller.dateController,
                      text: "Date",
                      readOnly: true,
                      onPress: () async {
                        DateTime? dateTime =
                            await showOmniDateTimePicker(context: context);

                        if (dateTime != null) {
                          // Store the selected DateTime for further use
                          controller.selectedDateTime = dateTime;
                          controller.dateController.text =
                              "${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}";
                        }
                      },
                    ),
                    const SizedBox(
                      height: 22,
                    ),
                    Text(shareRideCreating ? "Available Seats" : "Seat Needed",
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(
                      height: 16,
                    ),
                    Wrap(
                      spacing: 10,
                      children: [
                        GestureDetector(
                            onTap: () {
                              if (controller.seat.value > 1) {
                                controller.seat.value--;
                              }
                            },
                            child: const Icon(Icons.remove_circle_outline)),
                        Obx(() => Text(
                              controller.seat.value.toString(),
                              style: Theme.of(context).textTheme.titleMedium,
                            )),
                        GestureDetector(
                            onTap: () {
                              controller.seat.value++;
                            },
                            child: const Icon(Icons.add_circle_outline))
                      ],
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: vehicle != null ? vehicle.labourAvailable! : false,
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        "Do you need labour?",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 20),
                      Obx(
                        () => Row(
                          children: [
                            Checkbox(
                              activeColor: whiteBG,
                              value: controller.isLabourRequired.value,
                              checkColor: Colors.black,
                              onChanged: (value) {
                                controller.isLabourRequired.value =
                                    true; // Set "Yes"
                              },
                            ),
                            const Text("Yes"),
                            const SizedBox(width: 20),
                            Checkbox(
                              activeColor: whiteBG,
                              value: !controller.isLabourRequired.value,
                              checkColor: Colors.black,
                              onChanged: (value) {
                                controller.isLabourRequired.value =
                                    false; // Set "No"
                              },
                            ),
                            const Text("No"),
                          ],
                        ),
                      ),
                    ]).paddingSymmetric(vertical: 16),
              ),
              Obx(() => PrimaryBtn(
                  isActive: true,
                  onPress: () {
                    if (shareRideCreating) {
                      controller.createShareRide();
                    } else if (isShareRideSearching) {
                      controller.goToRideList();
                    } else if (page == "parcel") {
                      recieverDetails(context);
                    } else {
                      //ride search bottom
                      controller.createRideRequest();
                    }
                  },
                  isLoading: controller.isLoading.value,
                  height: 54,
                  width: Get.width)),
              const SizedBox(
                height: 20,
              ),
            ],
          ).paddingSymmetric(
            horizontal: 16,
          ),
        ),
      ),
    );
  }

  Future<dynamic> recieverDetails(BuildContext context) {
    return Get.bottomSheet(
      // reciever details
      SingleChildScrollView(
        child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20))),
            child: Column(children: [
              const SizedBox(
                height: 20,
              ),
              Text(
                "Reciever Details",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                textController: controller.recieverNameController,
                text: "Reciever Name",
              ),
              const SizedBox(
                height: 16,
              ),
              CustomTextField(
                textController: controller.recieverPhoneController,
                text: "Reciever Phone",
              ),
              const SizedBox(
                height: 16,
              ),
              CustomTextField(
                textController: controller.recieverAddressController,
                text: "Reciever Address",
              ),
              const SizedBox(
                height: 20,
              ),
              PrimaryBtn(
                  isActive: true,
                  onPress: () {
                    //ride search bottom
                    // rideSearchBottom(context, isHasReciever: true);
                    controller.createRideRequest();
                  },
                  isLoading: false,
                  height: 54,
                  width: Get.width)
            ])),
      ),
    );
  }
}
