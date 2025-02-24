import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:omni_datetime_picker/omni_datetime_picker.dart';
import 'package:ridedriver/app/Theme/colors.dart';

import '../../../../widgets/custom_text_field.dart';
import '../../../../widgets/primary_btn.dart';
import '../../controllers/passenger_home_controller_controller.dart';
import '../widgets/tokhn_service.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PassengerHomeController());

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Where You want to go?",
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(
            height: 22,
          ),
          CustomTextField(
              textController: controller.fromController,
              readOnly: true,
              text: "Your Location?..",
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
          Obx(() => Visibility(
                visible: controller.isPickupSelected.value,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 16,
                    ),
                    CustomTextField(
                      textController: controller.toController,
                      readOnly: true,
                      text: "Your Destination?..",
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
                        //       initialPosition:
                        //           const LatLng(23.7966732, 90.423296),
                        //       useCurrentLocation: true,
                        //       resizeToAvoidBottomInset: false,
                        //     ),
                        //   ),
                        // );
                      },
                    ),
                  ],
                ),
              )),
          const SizedBox(
            height: 22,
          ),
          Text(
            "Select Vehicle",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          const TokhnServices(),
          const SizedBox(
            height: 16,
          ),
          Obx(() => Visibility(
                visible: controller.approximateFare.value != 0,
                child: Text(
                    (controller.approximateFare.value != 0 &&
                            controller.distance.value != 0)
                        ? "Suggested fare: ${controller.approximateFare.value}৳ for distance ${controller.distance} km"
                        : "fare",
                    style: Theme.of(context).textTheme.bodyMedium),
              )),
          const SizedBox(height: 16),
          Obx(() => SizedBox(
                child: SizedBox(
                  height: 50,
                  child: CustomDropdown<String>(
                    decoration: CustomDropdownDecoration(
                      hintStyle: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: greyColor, fontSize: 13),
                      headerStyle: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(fontSize: 13),
                      closedBorder: Border.all(color: greyColor),
                      closedBorderRadius: const BorderRadius.all(
                        Radius.circular(8),
                      ),
                    ),
                    hintText: 'Select Vehicle type',
                    items: controller.selectedService.value != -1
                        ? controller.services[controller.selectedService.value]
                            .vehicles!
                            .map((vehicle) => vehicle.name)
                            .toList()
                        : [],
                    // initialItem: controller
                    //     .services[controller.selectedService.value]
                    //     .vehicles![0]
                    //     .name,
                    onChanged: (value) {
                      controller.selectedVehicle.value = controller
                          .services[controller.selectedService.value].vehicles!
                          .indexWhere((vehicle) => vehicle.name == value);
                      controller.vehicle = controller
                          .services[controller.selectedService.value]
                          .vehicles![controller.selectedVehicle.value];
                      controller.calculateFare();
                    },
                  ),
                ),
              )),
          Obx(() => Visibility(
                visible: controller.selectedVehicle.value != -1
                    ? controller
                            .services[controller.selectedService.value]
                            .vehicles![controller.selectedVehicle.value]
                            .extraOptions!["productTypeRequired"] ??
                        false
                    : false,
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 50,
                      child: CustomDropdown<String>(
                        decoration: CustomDropdownDecoration(
                          hintStyle: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(color: greyColor, fontSize: 13),
                          headerStyle:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    fontSize: 13,
                                  ),
                          closedBorder: Border.all(color: greyColor),
                          closedBorderRadius: const BorderRadius.all(
                            Radius.circular(8),
                          ),
                        ),
                        hintText: 'Select Product Type',
                        items: controller.productTypes.map((productType) {
                          return productType[
                              'name']!; // Use productType.name if it's an object
                        }).toList(),
                        // initialItem: controller.productTypes[0]['name'],
                        onChanged: (value) {
                          controller.selectedProductType.value = controller
                              .productTypes
                              .indexWhere((productType) =>
                                  productType['name'] == value);
                        },
                      ),
                    ),
                  ],
                ),
              )),
          Visibility(
              visible: true,
              // !isShareRideSearching,
              child: CustomTextField(
                keyboardType: TextInputType.number,
                text: "Fare",
                textController: controller.fareController,
                icon: const Icon(Icons.attach_money),
              )).paddingOnly(top: 16),
          const SizedBox(height: 16),
          CustomTextField(
            icon: const Icon(Icons.calendar_today),
            textController: controller.dateController,
            text: "Date & Time..",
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
          Obx(() => Visibility(
                visible: controller.selectedVehicle.value != -1
                    ? controller
                            .services[controller.selectedService.value]
                            .vehicles![controller.selectedVehicle.value]
                            .labourAvailable ??
                        false
                    : false,
                child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: lightGreyColor,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 16),
                        const Icon(Icons.person, color: darkGreyColor),
                        const SizedBox(width: 8),
                        Text("Lavour (Charge Applicable)",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: darkGreyColor,
                                )),
                        const Spacer(),
                        NumberPicker(
                            itemWidth: 20,
                            value: controller.labourNeed.value,
                            axis: Axis.horizontal,
                            minValue: 0,
                            maxValue: 100,
                            onChanged: (value) {
                              controller.labourNeed.value = value;
                              controller.addLavourCost();
                            }),
                        const SizedBox(width: 16),
                      ],
                    )).paddingOnly(top: 16),
              )),
          Obx(() => PrimaryBtn(
                  isActive: true,
                  onPress: () {
                    //ride search bottom
                    controller.createRideRequest();
                  },
                  isLoading: controller.isLoading.value,
                  height: 54,
                  width: Get.width)
              .paddingOnly(top: 16)),
          const SizedBox(height: 30),
        ],
      ).paddingSymmetric(horizontal: 16),
    );
  }
}
