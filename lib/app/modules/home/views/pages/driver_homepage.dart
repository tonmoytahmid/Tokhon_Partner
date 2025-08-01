import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/modules/home/controllers/driver_home_controller.dart';
import 'package:ridedriver/app/modules/home/views/pages/searchrequest.dart';
import 'package:ridedriver/app/modules/home/views/pages/todayriderequest.dart';
import 'package:ridedriver/app/modules/home/views/pages/tomorrowriderequest.dart';
import 'package:ridedriver/app/routes/app_pages.dart';

import 'package:ridedriver/app/widgets/offer_price/offer_price.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import 'package:ridedriver/app/widgets/ride_info_card.dart';

import 'package:ridedriver/const/const.dart';
import 'package:ridedriver/utils.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DriverHomePage extends StatelessWidget {
  const DriverHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final DriverHomeController controller = Get.put(DriverHomeController());

    return Obx(() => controller.isOnline.value
        ? Column(
            children: [
              // Loading widget (optional at the top)
              LoadingWidget(controller: controller),

              // Fixed Category Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(4, (index) {
                    final categories = [
                      'New'.tr,
                      'Today'.tr,
                      'Tomorrow'.tr,
                      'Search'.tr
                    ];
                    final isSelected =
                        controller.selectedCategory.value == index;

                    return GestureDetector(
                      onTap: () async {
                        if (index == 3) {
                          final pickedDate = await showDatePicker(
                            context: Get.context!,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2023),
                            lastDate: DateTime(2100),
                          );
                          if (pickedDate != null) {
                            controller.selectedSearchDate.value = pickedDate;
                            controller.selectedCategory.value = index;
                          }
                        } else {
                          controller.selectedCategory.value = index;
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        decoration: BoxDecoration(
                          color:
                              isSelected ? Colors.pinkAccent : Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              fontSize: 12,
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Scrollable Ride List based on category
              Expanded(
                child: Obx(() {
                  switch (controller.selectedCategory.value) {
                    case 0:
                      return Skeletonizer(
                        enabled: controller.isBottomLoading.value,
                        child: Visibility(
                          visible: controller.rideDetailsVisible.value,
                          child: Todayriderequest(controller: controller),
                        ),
                      );
                    case 1:
                      return RideRequest(controller: controller);
                    case 2:
                      return Tomorrowriderequest(controller: controller);
                    case 3:
                      return Searchrequest(controller: controller);
                    default:
                      return SizedBox();
                  }
                }),
              ),

              const SizedBox(height: 20),
            ],
          )

        // OFFLINE UI
        : Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Text("You are offline".tr,
                    style: Theme.of(context).textTheme.titleMedium),
                Text("Please go online to start receiving requests".tr),
                const SizedBox(height: 20),
                PrimaryBtn(
                  isActive: true,
                  onPress: controller.toggleStatus,
                  isLoading: false,
                  height: 44,
                  width: Get.width * 0.5,
                  text: 'Go Online'.tr,
                ),
              ],
            ),
          ));

    // return Obx(() => controller.isOnline.value
    //     ? Stack(
    //         children: [
    //           SingleChildScrollView(
    //             child: Column(
    //               mainAxisAlignment: MainAxisAlignment.center,
    //               children: [
    //                 LoadingWidget(controller: controller),

    //                 Padding(
    //                   padding: const EdgeInsets.symmetric(
    //                       vertical: 12.0, horizontal: 8),
    //                   child: Row(
    //                     mainAxisAlignment: MainAxisAlignment.spaceAround,
    //                     children: List.generate(4, (index) {
    //                       final categories = [
    //                         'New'.tr,
    //                         'Today'.tr,
    //                         'Tomorrow'.tr,
    //                         'Search'.tr
    //                       ];
    //                       final isSelected =
    //                           controller.selectedCategory.value == index;

    //                       return GestureDetector(
    //                         onTap: () async {
    //                           if (index == 3) {
    //                             // Show calendar when tapping "Search"
    //                             final pickedDate = await showDatePicker(
    //                               context: Get.context!,
    //                               initialDate: DateTime.now(),
    //                               firstDate: DateTime(2023),
    //                               lastDate: DateTime(2100),
    //                             );
    //                             if (pickedDate != null) {
    //                               controller.selectedSearchDate.value =
    //                                   pickedDate;
    //                               controller.selectedCategory.value = index;
    //                             }
    //                           } else {
    //                             controller.selectedCategory.value = index;
    //                           }
    //                         },
    //                         child: Container(
    //                           padding: const EdgeInsets.symmetric(
    //                               vertical: 8, horizontal: 16),
    //                           decoration: BoxDecoration(
    //                             color: isSelected
    //                                 ? Colors.pinkAccent
    //                                 : Colors.grey[300],
    //                             borderRadius: BorderRadius.circular(12),
    //                           ),
    //                           child: FittedBox(
    //                             fit: BoxFit.scaleDown,
    //                             child: Text(
    //                               categories[index],
    //                               style: TextStyle(
    //                                 fontSize: 10,
    //                                 color: isSelected
    //                                     ? Colors.white
    //                                     : Colors.black,
    //                                 fontWeight: isSelected
    //                                     ? FontWeight.bold
    //                                     : FontWeight.normal,
    //                               ),
    //                             ),
    //                           ),
    //                         ),
    //                       );
    //                     }),
    //                   ),
    //                 ),

    //                 // Here you can add the widget or list that changes by category, e.g.:
    //                 Obx(() {
    //                   switch (controller.selectedCategory.value) {
    //                     case 0:
    //                       return Skeletonizer(
    //                           enabled: controller.isBottomLoading.value,
    //                           child: Visibility(
    //                               visible: controller.rideDetailsVisible.value,
    //                               child: Todayriderequest(
    //                                   controller: controller)));
    //                     case 1:
    //                       return RideRequest(controller: controller);
    //                     case 2:
    //                       return Tomorrowriderequest(controller: controller);
    //                     case 3:
    //                       return Searchrequest(controller: controller);
    //                     default:
    //                       return SizedBox();
    //                   }
    //                 }),

    //                 // Skeletonizer(
    //                 //     enabled: controller.isBottomLoading.value,
    //                 //     child: Visibility(
    //                 //         visible: controller.rideDetailsVisible.value,
    //                 //         child: RideRequest(controller: controller))),
    //                 const SizedBox(
    //                   height: 20,
    //                 ),
    //               ],
    //             ),
    //           )
    //         ],
    //       )
    //     : Center(
    //         child: Column(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           crossAxisAlignment: CrossAxisAlignment.center,
    //           children: [
    //             const SizedBox(
    //               height: 20,
    //             ),
    //             Text("You are offline".tr,
    //                 style: Theme.of(context).textTheme.titleMedium),
    //             Text(
    //               "Please go online to start receiving requests".tr,
    //             ),
    //             const SizedBox(
    //               height: 20,
    //             ),
    //             PrimaryBtn(
    //                 isActive: true,
    //                 onPress: () {
    //                   controller.toggleStatus();
    //                 },
    //                 isLoading: false,
    //                 height: 44,
    //                 width: Get.width * 0.5,
    //                 text: 'Go Online'.tr),
    //           ],
    //         ),
    //       ));
  }
}

// ignore: must_be_immutable
class RideRequest extends StatelessWidget {
  String? departureLocation;
  String? arrivalLocation;
  String? price;
  String? driverName;
  double? driverRating;
  String? driverpic;
  VoidCallback? onTap;
  RideRequest({
    this.departureLocation,
    this.arrivalLocation,
    this.price,
    this.driverName,
    this.driverRating,
    this.driverpic,
    this.onTap,
    required this.controller,
    super.key,
  });

  final DriverHomeController controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Container(
      decoration: const BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),

      child: Obx(() {
        if (controller.isBottomLoading.value) {
          return SizedBox.shrink(); // or any loading placeholder
        }

        // Step 1: Sort rides ONCE outside itemBuilder
        final sortedRides = [...controller.rideRequests]
          ..sort((a, b) => a.time!.compareTo(b.time!)); // ascending order

        return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: sortedRides.length,
          itemBuilder: (context, index) {
            final ride = sortedRides[index];

            // Step 2: Find original index of ride in unsorted list
            final originalIndex =
                controller.rideRequests.indexWhere((r) => r.id == ride.id);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 5,
                ),
                RideInfoCard(
                  seat: 0,
                  departureTime:
                      Utils().formatDateTime(ride.time ?? DateTime.now()),
                  departureLocation: departureLocation ?? ride.pickupPlace,
                  arrivalLocation: arrivalLocation ?? ride.destinationPlace,
                  price: price ?? ride.fare.toString(),
                  information: ride.vehicleType ?? "Vehicle Type",
                  driverName: driverName ?? ride.userName ?? "Driver name",
                  driverRating: driverRating ?? ride.userRating ?? 0,
                  driverpic:
                      (ride.driverPic != null && ride.driverPic!.isNotEmpty)
                          ? ride.driverPic!
                          : (ride.userPic != null && ride.userPic!.isNotEmpty)
                              ? ride.userPic!
                              : AppConst.profilePic,
                  onTap: () {},
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Text(
                      //   "Offer_form_Customer".tr,
                      //   style: Theme.of(context).textTheme.bodyMedium,
                      // ),
                      // const SizedBox(height: 10),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: [
                      //     const SizedBox(width: 20),
                      //     Text("৳",
                      //         style: Theme.of(context).textTheme.titleLarge),
                      //     SizedBox(
                      //       width: 120,
                      //       child: TextFormField(
                      //         keyboardType: TextInputType.number,
                      //         controller: controller.priceControllers[
                      //             originalIndex], // use originalIndex here
                      //         textAlign: TextAlign.center,
                      //         style: Theme.of(context).textTheme.titleLarge,
                      //         decoration: InputDecoration(
                      //           fillColor: whiteColor,
                      //           hintText: "Offer Price",
                      //           hintStyle:
                      //               Theme.of(context).textTheme.titleLarge,
                      //           border: InputBorder.none,
                      //           enabledBorder: InputBorder.none,
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      OfferPrice(
                          index:
                              originalIndex), // use originalIndex here too if applicable
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (!controller.isBottomLoading.value)
                            Row(
                              children: [
                                Visibility(
                                  visible: ride.extraDetails != null
                                      ? ride.extraDetails!["outsideCity"] ??
                                          false
                                      : false,
                                  child: Text(
                                    ride.extraDetails != null
                                        ? ride.extraDetails!["outsideCity"] ??
                                                false
                                            ? "Outside City"
                                            : "Inside City"
                                        : "Inside City",
                                    style:
                                        Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Visibility(
                                  visible: ride.extraDetails != null
                                      ? ride.extraDetails!["labourRequired"] ??
                                          false
                                      : false,
                                  child: Text(
                                    "${ride.extraDetails!["labourNeed"]} Labour Required",
                                    style:
                                        Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                              ],
                            ).paddingSymmetric(horizontal: 16),
                        ],
                      ),
                      if (!controller.isBottomLoading.value)
                        Visibility(
                          visible: ride.extraDetails != null
                              ? ride.extraDetails!["productType"] != null
                              : false,
                          child: Text(
                            "Product Type: ${ride.extraDetails!["productType"]}",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ).paddingSymmetric(horizontal: 16),
                        ),
                      if (!controller.isBottomLoading.value)
                        Visibility(
                          visible: ride.extraDetails != null
                              ? ride.extraDetails!["dateTimeRequired"] ?? false
                              : false,
                          child: Text(
                            ride.extraDetails!["dateTimeRequired"] != false
                                ? "Time: ${ride.time.toString()}"
                                : "",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                      const SizedBox(height: 10),
                      Align(
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.8,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Obx(
                            () => PrimaryBtn(
                              isActive: true,
                              onPress: () {
                                controller.onBid(
                                    originalIndex); // use originalIndex here
                                Navigator.of(context).pop();
                                Get.offAllNamed(Routes.HOME, arguments: 2);
                              },
                              isLoading: false,
                              height: 44,
                              width: double.infinity,
                              text: "bid_for_bdt".trParams({
                                "amount": controller
                                    .priceControllers[originalIndex].value.text
                              }),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      }),

      // child: Obx(() => ListView.builder(
      //       shrinkWrap: true,
      //       physics: NeverScrollableScrollPhysics(),
      //       itemCount: controller.isBottomLoading.value
      //           ? 0
      //           : controller.rideRequests.length,

      //       itemBuilder: (context, index) {

      //         final sortedRides = [...controller.rideRequests]
      //           ..sort((a, b) => a.time!.compareTo(b.time!)); // ascending order
      //         final ride =
      //             controller.isBottomLoading.value ? null : sortedRides[index];

      //         // final ride = controller.isBottomLoading.value
      //         //     ? null
      //         //     : controller.rideRequests[index];

      //         return Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             controller.isBottomLoading.value
      //                 ? RideInfoCard(
      //                     departureLocation: "Dhaka, Mirpur",
      //                     arrivalLocation: "Dhaka, Notun Bazar",
      //                     price: "350",
      //                     driverName: "Md. Shihab Uddin",
      //                     driverRating: 4.5,
      //                     driverpic: AppConst.profilePic,
      //                     onTap: () {})
      //                 : RideInfoCard(
      //                     seat: 0,
      //                     departureTime: Utils()
      //                         .formatDateTime(ride!.time ?? DateTime.now()),
      //                     departureLocation:
      //                         departureLocation ?? ride.pickupPlace,
      //                     arrivalLocation:
      //                         arrivalLocation ?? ride.destinationPlace,
      //                     price: price ?? ride.fare.toString(),
      //                     information: ride.vehicleType ?? "Vehicle Type",
      //                     driverName:
      //                         driverName ?? ride.userName ?? "Driver name",
      //                     driverRating: driverRating ?? ride.userRating ?? 0,
      //                     driverpic: ride.driverPic?.isNotEmpty == true
      //                         ? ride.driverPic!
      //                         : ride.userPic?.isNotEmpty == true
      //                             ? ride.userPic!
      //                             : AppConst.profilePic,
      //                     onTap: () {},
      //                     content: Column(
      //                       mainAxisSize: MainAxisSize.min,
      //                       children: [
      //                         Text(
      //                           "Offer_form_Customer".tr,
      //                           style: Theme.of(context).textTheme.bodyMedium,
      //                         ),
      //                         const SizedBox(
      //                           height: 10,
      //                         ),
      //                         Row(
      //                           mainAxisAlignment: MainAxisAlignment.center,
      //                           children: [
      //                             const SizedBox(
      //                               width: 20,
      //                             ),
      //                             Text("৳",
      //                                 style: Theme.of(context)
      //                                     .textTheme
      //                                     .titleLarge),
      //                             SizedBox(
      //                                 width: 120,
      //                                 child: TextFormField(
      //                                   keyboardType: TextInputType.number,
      //                                   // focusNode: node,
      //                                   controller:
      //                                       controller.priceControllers[index],
      //                                   textAlign: TextAlign.center,
      //                                   style: Theme.of(context)
      //                                       .textTheme
      //                                       .titleLarge,
      //                                   // onChanged: (String text) {
      //                                   //   final sanitizedValue =
      //                                   //       text.replaceAll(RegExp(r'[^\d.]'), '');
      //                                   //   if (sanitizedValue.isNotEmpty &&
      //                                   //       double.tryParse(sanitizedValue) != null) {
      //                                   //     driverHomeController.priceControllers[index].text =
      //                                   //         sanitizedValue;
      //                                   //     driverHomeController.priceControllers.refresh();
      //                                   //   }
      //                                   // },
      //                                   // onEditingComplete: () {
      //                                   //   isEditing(false);
      //                                   //   node.unfocus();
      //                                   // },
      //                                   // onTap: () {
      //                                   //   isEditing(true);
      //                                   // },
      //                                   decoration: InputDecoration(
      //                                       fillColor: whiteColor,
      //                                       hintText: "Offer Price",
      //                                       hintStyle: Theme.of(context)
      //                                           .textTheme
      //                                           .titleLarge,
      //                                       border: InputBorder.none,
      //                                       enabledBorder: InputBorder.none),
      //                                 )),
      //                             // const SizedBox(
      //                             //   width: 10,
      //                             // ),
      //                             // Obx(() => GestureDetector(
      //                             //     onTap: () {
      //                             //       if (node.hasFocus) {
      //                             //         node.unfocus();
      //                             //         isEditing(false);
      //                             //       } else {
      //                             //         node.requestFocus();
      //                             //         isEditing(true);
      //                             //       }
      //                             //     },
      //                             //     child: Icon(isEditing.value
      //                             //         ? Icons.done
      //                             //         : Icons.mode_edit_outline_sharp))),
      //                           ],
      //                         ),
      //                         OfferPrice(
      //                           index: index,
      //                         ),
      //                         const SizedBox(height: 10),
      //                         Row(
      //                           mainAxisAlignment:
      //                               MainAxisAlignment.spaceBetween,
      //                           children: [
      //                             if (!controller.isBottomLoading.value)
      //                               Row(
      //                                 children: [
      //                                   Visibility(
      //                                     visible: ride.extraDetails != null
      //                                         ? ride.extraDetails![
      //                                                 "outsideCity"] ??
      //                                             false
      //                                         : false,
      //                                     child: Text(
      //                                       ride.extraDetails != null
      //                                           ? ride.extraDetails![
      //                                                       "outsideCity"] ??
      //                                                   false
      //                                               ? "Outside City"
      //                                               : "Inside City"
      //                                           : "Inside City",
      //                                       style: Theme.of(context)
      //                                           .textTheme
      //                                           .bodyLarge,
      //                                     ),
      //                                   ),
      //                                   const SizedBox(width: 16),
      //                                   Visibility(
      //                                     visible: ride.extraDetails != null
      //                                         ? ride.extraDetails![
      //                                                 "labourRequired"] ??
      //                                             false
      //                                         : false,
      //                                     child: Text(
      //                                       "${ride.extraDetails!["labourNeed"]} Labour Required",
      //                                       style: Theme.of(context)
      //                                           .textTheme
      //                                           .bodyLarge,
      //                                     ),
      //                                   ),
      //                                 ],
      //                               ).paddingSymmetric(horizontal: 16),
      //                           ],
      //                         ),
      //                         if (!controller.isBottomLoading.value)
      //                           Visibility(
      //                             visible: ride.extraDetails != null
      //                                 ? ride.extraDetails!["productType"] !=
      //                                     null
      //                                 : false,
      //                             child: Text(
      //                               "Product Type: ${ride.extraDetails!["productType"]}",
      //                               style:
      //                                   Theme.of(context).textTheme.bodyLarge,
      //                             ).paddingSymmetric(horizontal: 16),
      //                           ),
      //                         if (!controller.isBottomLoading.value)
      //                           Visibility(
      //                             visible: ride.extraDetails != null
      //                                 ? ride.extraDetails![
      //                                         "dateTimeRequired"] ??
      //                                     false
      //                                 : false,
      //                             child: Text(
      //                               ride.extraDetails != null &&
      //                                       ride.extraDetails![
      //                                               "dateTimeRequired"] !=
      //                                           false
      //                                   ? "Time: ${ride.time.toString()}"
      //                                   : "",
      //                               style:
      //                                   Theme.of(context).textTheme.bodyLarge,
      //                             ),
      //                           ),
      //                         const SizedBox(height: 10),
      //                         Align(
      //                           child: Container(
      //                             width:
      //                                 MediaQuery.of(context).size.width * 0.8,
      //                             padding: const EdgeInsets.symmetric(
      //                                 horizontal: 16),
      //                             child: Obx(
      //                               () => PrimaryBtn(
      //                                 isActive: true,
      //                                 onPress: () {

      //                                   controller.onBid(index);

      //                                    Navigator.of(context).pop();

      //                                      Get.offAllNamed(Routes.HOME, arguments: 2);

      //                                 },
      //                                 isLoading: false,
      //                                 height: 44,
      //                                 width: double
      //                                     .infinity, // now safe because wrapped in bounded Container
      //                                 text: "bid_for_bdt".trParams({
      //                                   "amount": controller
      //                                       .priceControllers[index].value.text
      //                                 }),
      //                               ),
      //                             ),
      //                           ),
      //                         ),
      //                         const SizedBox(height: 5),
      //                       ],
      //                     ),
      //                   ),

      //             // OfferPrice(offerPrice: localOfferPrice),
      //             // OfferPrice(
      //             //   index: index,
      //             // ),
      //             // const SizedBox(height: 10),
      //             // Row(
      //             //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //             //   children: [
      //             //     if (!controller.isBottomLoading.value)
      //             //       Row(
      //             //         children: [
      //             //           Visibility(
      //             //             visible: ride!.extraDetails != null
      //             //                 ? ride.extraDetails!["outsideCity"] ?? false
      //             //                 : false,
      //             //             child: Text(
      //             //               ride.extraDetails != null
      //             //                   ? ride.extraDetails!["outsideCity"] ?? false
      //             //                       ? "Outside City"
      //             //                       : "Inside City"
      //             //                   : "Inside City",
      //             //               style: Theme.of(context).textTheme.bodyLarge,
      //             //             ),
      //             //           ),
      //             //           const SizedBox(width: 16),
      //             //           Visibility(
      //             //             visible: ride.extraDetails != null
      //             //                 ? ride.extraDetails!["labourRequired"] ??
      //             //                     false
      //             //                 : false,
      //             //             child: Text(
      //             //               "${ride.extraDetails!["labourNeed"]} Labour Required",
      //             //               style: Theme.of(context).textTheme.bodyLarge,
      //             //             ),
      //             //           ),
      //             //         ],
      //             //       ).paddingSymmetric(horizontal: 16),
      //             //   ],
      //             // ),
      //             // if (!controller.isBottomLoading.value)
      //             //   Visibility(
      //             //     visible: ride!.extraDetails != null
      //             //         ? ride.extraDetails!["productType"] != null
      //             //         : false,
      //             //     child: Text(
      //             //       "Product Type: ${ride.extraDetails!["productType"]}",
      //             //       style: Theme.of(context).textTheme.bodyLarge,
      //             //     ).paddingSymmetric(horizontal: 16),
      //             //   ),
      //             // if (!controller.isBottomLoading.value)
      //             //   Visibility(
      //             //     visible: ride!.extraDetails != null
      //             //         ? ride.extraDetails!["dateTimeRequired"] ?? false
      //             //         : false,
      //             //     child: Text(
      //             //       ride.extraDetails != null &&
      //             //               ride.extraDetails!["dateTimeRequired"] != false
      //             //           ? "Time: ${ride.time.toString()}"
      //             //           : "",
      //             //       style: Theme.of(context).textTheme.bodyLarge,
      //             //     ),
      //             //   ),
      //             // const SizedBox(height: 10),
      //             // Align(
      //             //   child: Padding(
      //             //       padding: const EdgeInsets.symmetric(horizontal: 16),
      //             //       child: Obx(
      //             //         () => PrimaryBtn(
      //             //           isActive: true,
      //             //           onPress: () {
      //             //             controller.onBid(index);
      //             //           },
      //             //           isLoading: false,
      //             //           height: 44,
      //             //           width: double.infinity,
      //             //           text: "bid_for_bdt".trParams({
      //             //             "amount":
      //             //                 controller.priceControllers[index].value.text
      //             //           }),
      //             //         ),
      //             //       )),
      //             // ),

      //             // const SizedBox(height: 5),
      //           ],
      //         );
      //       },
      //     )),
    ));
  }
}

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({
    super.key,
    required this.controller,
  });

  final DriverHomeController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Visibility(
          visible: controller.isBottomLoading.value,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 10,
              ),

              (controller.loadingStatus.value ==
                      'Added bid. waiting for response')
                  ? Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${'Added bid.'.tr}\n',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: 'waiting for response'.tr,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    )
                  : Text(
                      controller.loadingStatus.value.tr,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),

              const SizedBox(
                width: 16,
              ),
              controller.loadingStatus.value == 'finding_ride_request'
                  ? LoadingAnimationWidget.threeRotatingDots(
                      color: primaryColor,
                      size: 30,
                    )
                  : Icon(Icons.check, color: primaryColor, size: 60),
              // const SizedBox(
              //   height: 10,
              // ),
              // if (controller.loadingStatus.value != 'finding_ride_request')
              //   TextButton(
              //     style: TextButton.styleFrom(
              //       backgroundColor: primaryColor,
              //       foregroundColor: Colors.white,
              //       padding:
              //           const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(20),
              //       ),
              //     ),
              //     onPressed: () {
              //       Get.offAllNamed(Routes.HOME, arguments: 2);
              //     },
              //     child: const Text("View bids"),
              //   ),
            ],
          ),
        ));
  }
}
