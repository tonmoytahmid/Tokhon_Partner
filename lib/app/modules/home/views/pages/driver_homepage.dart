import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/modules/home/controllers/driver_home_controller.dart';
import 'package:ridedriver/app/widgets/map.dart/poly_line_controller.dart';
import 'package:ridedriver/app/widgets/offer_price/offer_price.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import 'package:ridedriver/app/widgets/ride_info_card.dart';
import 'package:ridedriver/const/const.dart';
import 'package:ridedriver/utils.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../packages/draggable_sheet/dragable_sheet.dart';
import '../../../../widgets/map.dart/polymap.dart';

class DriverHomePage extends StatelessWidget {
  const DriverHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final DriverHomeController controller = Get.put(DriverHomeController());

    return Obx(() => controller.isOnline.value
        ? Stack(
            children: [
              // Container(),

              // controller.isBottomLoading.value
              //     ? const SizedBox()
              //     : GetBuilder(
              //         init: PolylineController(
              //             pickupLocation:
              //                 "${controller.rideRequests[0].pickupPoint["latitude"]},${controller.rideRequests[0].pickupPoint["longitude"]}",
              //             destinationLocation:
              //                 "${controller.rideRequests[0].destination["latitude"]},${controller.rideRequests[0].destination["longitude"]}"),
              //         builder: (controller) => PolyMap()),
              // controller.isBottomLoading.value
              //     ? const SizedBox()
              //     : PolyMap(
              //         pickupLocation:
              //             "${controller.rideRequests[0].pickupPoint["latitude"]},${controller.rideRequests[0].pickupPoint["longitude"]}",
              //         destination:
              //             "${controller.rideRequests[0].destination["latitude"]},${controller.rideRequests[0].destination["longitude"]}",
              //       ),
              MyDraggableSheet(
                  initialChildSize: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LoadingWidget(controller: controller),
                      Skeletonizer(
                          enabled: controller.isBottomLoading.value,
                          child: Visibility(
                              visible: controller.rideDetailsVisible.value,
                              child: RideRequest(controller: controller))),
                      const SizedBox(
                        height: 20,
                      ),
                      controller.isBottomLoading.value
                          ? SizedBox()
                          : PrimaryBtn(
                              isActive: true,
                              onPress: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => GetBuilder(
                                        init: PolylineController(
                                            pickupLocation:
                                                "${controller.rideRequests[0].pickupPoint["latitude"]},${controller.rideRequests[0].pickupPoint["longitude"]}",
                                            destinationLocation:
                                                "${controller.rideRequests[0].destination["latitude"]},${controller.rideRequests[0].destination["longitude"]}"),
                                        builder: (controller) => PolyMap())));
                              },
                              isLoading: false,
                              height: 44,
                              width: Get.width * 0.8,
                              text: 'View on Map'.tr),
                    ],
                  )),
            ],
          )
        : Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 20,
                ),
                Text("You are offline".tr,
                    style: Theme.of(context).textTheme.titleMedium),
                Text(
                  "Please go online to start receiving requests".tr,
                ),
                const SizedBox(
                  height: 20,
                ),
                PrimaryBtn(
                    isActive: true,
                    onPress: () {
                      controller.toggleStatus();
                    },
                    isLoading: false,
                    height: 44,
                    width: Get.width * 0.5,
                    text: 'Go Online'.tr),
              ],
            ),
          ));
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
      child: Obx(() => ListView.builder(
            shrinkWrap: true,
            physics:
                NeverScrollableScrollPhysics(), // or remove if you want scroll
            itemCount: controller.isBottomLoading.value
                ? 0
                : controller.rideRequests.length,
            itemBuilder: (context, index) {
              final ride = controller.isBottomLoading.value
                  ? null
                  : controller.rideRequests[index];
              RxDouble localOfferPrice = (ride?.fare ?? 0.0).obs;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  controller.isBottomLoading.value
                      ? RideInfoCard(
                          departureLocation: "Dhaka, Mirpur",
                          arrivalLocation: "Dhaka, Notun Bazar",
                          price: "350",
                          driverName: "Md. Shihab Uddin",
                          driverRating: 4.5,
                          driverpic: AppConst.profilePic,
                          onTap: () {})
                      : RideInfoCard(
                          seat: 0,
                          departureTime: Utils()
                              .formatDateTime(ride!.time ?? DateTime.now()),
                          departureLocation:
                              departureLocation ?? ride.pickupPlace,
                          arrivalLocation:
                              arrivalLocation ?? ride.destinationPlace,
                          price: price ?? ride.fare.toString(),
                          driverName:
                              driverName ?? ride.userName ?? "Driver name",
                          driverRating: driverRating ?? ride.userRating ?? 0,
                          driverpic: ride.driverPic?.isNotEmpty == true
                              ? ride.driverPic!
                              : ride.userPic?.isNotEmpty == true
                                  ? ride.userPic!
                                  : AppConst.profilePic,
                          onTap: () {}),

                  // OfferPrice(offerPrice: localOfferPrice),
                  OfferPrice(
                    textController: controller.priceControllers[index],
                    controller: controller,
                    price: localOfferPrice.value,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (!controller.isBottomLoading.value)
                        Row(
                          children: [
                            Visibility(
                              visible: ride!.extraDetails != null
                                  ? ride.extraDetails!["outsideCity"] ?? false
                                  : false,
                              child: Text(
                                ride.extraDetails != null
                                    ? ride.extraDetails!["outsideCity"] ?? false
                                        ? "Outside City"
                                        : "Inside City"
                                    : "Inside City",
                                style: Theme.of(context).textTheme.bodyLarge,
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
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          ],
                        ).paddingSymmetric(horizontal: 16),
                    ],
                  ),
                  if (!controller.isBottomLoading.value)
                    Visibility(
                      visible: ride!.extraDetails != null
                          ? ride.extraDetails!["productType"] != null
                          : false,
                      child: Text(
                        "Product Type: ${ride.extraDetails!["productType"]}",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ).paddingSymmetric(horizontal: 16),
                    ),
                  if (!controller.isBottomLoading.value)
                    Visibility(
                      visible: ride!.extraDetails != null
                          ? ride.extraDetails!["dateTimeRequired"] ?? false
                          : false,
                      child: Text(
                        ride.extraDetails != null &&
                                ride.extraDetails!["dateTimeRequired"] != false
                            ? "Time: ${ride.time.toString()}"
                            : "",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  const SizedBox(height: 10),
                  Align(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: PrimaryBtn(
                        isActive: true,
                        onPress: () {
                          controller.onBid(index);
                        },
                        isLoading: false,
                        height: 44,
                        width: double.infinity,
                        text: "bid_for_bdt".trParams(
                            {"amount": localOfferPrice.value.toString()}),
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),
                ],
              );
            },
          )),
      // child: Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   children: [
      //     controller.isBottomLoading.value
      //         ? RideInfoCard(
      //             departureLocation: "dhaka, Mirpur",
      //             arrivalLocation: "Dhaka, Notun bazar",
      //             price: "350",
      //             driverName: "Md. Shihab Uddin",
      //             driverRating: 4.5,
      //             driverpic: AppConst.profilePic,
      //             onTap: () {})
      //         : RideInfoCard(
      //             seat: 0,
      //             departureTime: Utils().formatDateTime(
      //                 controller.rideRequests[0].time ?? DateTime.now()),
      //             departureLocation: departureLocation ??
      //                 controller.rideRequests[0].pickupPlace,
      //             arrivalLocation: arrivalLocation ??
      //                 controller.rideRequests[0].destinationPlace,
      //             price:
      //                 price ?? controller.rideRequests[0].fare.toString(),
      //             driverName: driverName ??
      //                 controller.rideRequests[0].userName ??
      //                 "Driver name",
      //             driverRating: driverRating ??
      //                 controller.rideRequests[0].userRating ??
      //                 0,
      //             // driverpic: controller.rideRequests[0].driverPic ??
      //             //     controller.rideRequests[0].userPic ??
      //             //     AppConst.profilePic,
      //             driverpic: controller
      //                         .rideRequests[0].driverPic?.isNotEmpty ==
      //                     true
      //                 ? controller.rideRequests[0].driverPic!
      //                 : controller.rideRequests[0].userPic?.isNotEmpty ==
      //                         true
      //                     ? controller.rideRequests[0].userPic!
      //                     : AppConst.profilePic,
      //             onTap: () {}),

      //     Obx(() {
      //       if (controller.isBottomLoading.value) {
      //         return OfferPrice(controller: controller);
      //       } else if (controller.rideRequests.isNotEmpty) {
      //         return OfferPrice(
      //           controller: controller,
      //           price: controller.rideRequests[0].fare,
      //         );
      //       } else {
      //         // Handle the case where rideRequests is empty
      //         return OfferPrice(
      //             controller: controller); // or show an empty state
      //       }
      //     }),
      //     const SizedBox(
      //       height: 10,
      //     ),
      //     // show labourRequired or not & outside city or inside city
      //     Row(
      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //       children: [
      //         if (!controller.isBottomLoading.value)
      //           Row(
      //             children: [
      //               Visibility(
      //                 visible:
      //                     controller.rideRequests[0].extraDetails != null
      //                         ? controller.rideRequests[0]
      //                                 .extraDetails!["outsideCity"] ??
      //                             false
      //                         : false,
      //                 child: Text(
      //                   controller.rideRequests[0].extraDetails != null
      //                       ? controller.rideRequests[0]
      //                                   .extraDetails!["outsideCity"] ??
      //                               false
      //                           ? "Outside City"
      //                           : "Inside City"
      //                       : "Inside City",
      //                   style: Theme.of(context).textTheme.bodyLarge,
      //                 ),
      //               ),
      //               const SizedBox(
      //                 width: 16,
      //               ),
      //               Visibility(
      //                 visible:
      //                     controller.rideRequests[0].extraDetails != null
      //                         ? controller.rideRequests[0]
      //                                 .extraDetails!["labourRequired"] ??
      //                             false
      //                         : false,
      //                 child: Text(
      //                   "${controller.rideRequests[0].extraDetails!["labourNeed"]} Labour Required",
      //                   style: Theme.of(context).textTheme.bodyLarge,
      //                 ),
      //               ),
      //             ],
      //           ).paddingSymmetric(horizontal: 16),
      //       ],
      //     ),
      //     if (!controller.isBottomLoading.value)
      //       Visibility(
      //         visible: controller.rideRequests[0].extraDetails != null
      //             ? controller
      //                     .rideRequests[0].extraDetails!["productType"] !=
      //                 null
      //             : false,
      //         child: Text(
      //           "Product Type: ${controller.rideRequests[0].extraDetails!["productType"]}",
      //           style: Theme.of(context).textTheme.bodyLarge,
      //         ).paddingSymmetric(horizontal: 16),
      //       ),
      //     if (!controller.isBottomLoading.value)
      //       Visibility(
      //         visible: controller.rideRequests[0].extraDetails != null
      //             ? controller.rideRequests[0]
      //                     .extraDetails!["dateTimeRequired"] ??
      //                 false
      //             : false,
      //         child: Text(
      //           controller.rideRequests[0].extraDetails != null
      //               ? controller.rideRequests[0]
      //                           .extraDetails!["dateTimeRequired"] ??
      //                       false
      //                   ? "Time: ${controller.rideRequests[0].time.toString()}"
      //                   : ""
      //               : "",
      //           style: Theme.of(context).textTheme.bodyLarge,
      //         ),
      //       ),
      //     const SizedBox(
      //       height: 10,
      //     ),
      //     Row(
      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //       children: [
      //         Obx(() => PrimaryBtn(
      //               isActive: true,
      //               onPress: () {
      //                 controller.onBid();
      //               },
      //               isLoading: false,
      //               height: 44,
      //               width: Get.width * 0.5,
      //               text: "bid_for_bdt".trParams(
      //                   {"amount": controller.offerPrice.toString()}),
      //               //text: 'BID for BDT ${controller.offerPrice}'
      //             )),

      //         //accept or skip
      //         SecondaryBtn(
      //             isActive: true,
      //             onPress: () {
      //               controller.onSkip();
      //               // debugPrint("Skip");
      //               // controller.isBottomLoading.value = true;
      //               // Future.delayed(const Duration(seconds: 10), () {
      //               //   controller.isBottomLoading.value = false;
      //               //   controller.mylocation("23.8244648,90.4174981");
      //               // });
      //             },
      //             isLoading: false,
      //             height: 44,
      //             width: Get.width * 0.38,
      //             text: 'Skip'.tr),
      //       ],
      //     ).paddingSymmetric(horizontal: 16, vertical: 5),
      //     const SizedBox(
      //       height: 5,
      //     )
      //   ],
      // )),
    ));
  }
}

//previous code
// class RideRequest extends StatelessWidget {
//   const RideRequest({
//     super.key,
//     required this.controller,
//   });

//   final DriverHomeController controller;

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Container(
//           decoration: const BoxDecoration(
//             color: whiteColor,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(20),
//               topRight: Radius.circular(20),
//             ),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               controller.isBottomLoading.value
//                   ? RideInfoCard(
//                       departureLocation: "dhaka, Mirpur",
//                       arrivalLocation: "Dhaka, Notun bazar",
//                       price: "350",
//                       driverName: "Md. Shihab Uddin",
//                       driverRating: 4.5,
//                       driverpic: AppConst.profilePic,
//                       onTap: () {})
//                   : RideInfoCard(
//                       departureLocation: controller.rideRequests[0].pickupPlace,
//                       arrivalLocation:
//                           controller.rideRequests[0].destinationPlace,
//                       price: controller.rideRequests[0].fare.toString(),
//                       driverName:
//                           controller.rideRequests[0].userName ?? "Driver name",
//                       driverRating: controller.rideRequests[0].userRating ?? 0,
//                       driverpic: controller.rideRequests[0].userPic ??
//                           AppConst.profilePic,
//                       onTap: () {}),
//               Obx(() {
//                 if (controller.isBottomLoading.value) {
//                   return OfferPrice(controller: controller);
//                 } else if (controller.rideRequests.isNotEmpty) {
//                   debugPrint(controller.rideRequests[0].fare.toString());
//                   //fare data type
//                   debugPrint(
//                       controller.rideRequests[0].fare.runtimeType.toString());
//                   // return OfferPrice(controller: controller);
//                   return OfferPrice(
//                     controller: controller,
//                     price: controller.rideRequests[0].fare,
//                   );
//                 } else {
//                   // Handle the case where rideRequests is empty
//                   return OfferPrice(
//                       controller: controller); // or show an empty state
//                 }
//               }),
//               const SizedBox(
//                 height: 10,
//               ),
//               // show labourRequired or not & outside city or inside city
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   if (!controller.isBottomLoading.value)
//                     Row(
//                       children: [
//                         Visibility(
//                           visible:
//                               controller.rideRequests[0].extraDetails != null
//                                   ? controller.rideRequests[0]
//                                           .extraDetails!["outsideCity"] ??
//                                       false
//                                   : false,
//                           child: Text(
//                             controller.rideRequests[0].extraDetails != null
//                                 ? controller.rideRequests[0]
//                                             .extraDetails!["outsideCity"] ??
//                                         false
//                                     ? "Outside City"
//                                     : "Inside City"
//                                 : "Inside City",
//                             style: Theme.of(context).textTheme.bodyLarge,
//                           ),
//                         ),
//                         const SizedBox(
//                           width: 16,
//                         ),
//                         Visibility(
//                           visible:
//                               controller.rideRequests[0].extraDetails != null
//                                   ? controller.rideRequests[0]
//                                           .extraDetails!["labourRequired"] ??
//                                       false
//                                   : false,
//                           child: Text(
//                             "${controller.rideRequests[0].extraDetails!["labourNeed"]} Labour Required",
//                             style: Theme.of(context).textTheme.bodyLarge,
//                           ),
//                         ),
//                       ],
//                     ).paddingSymmetric(horizontal: 16),
//                 ],
//               ),
//               if (!controller.isBottomLoading.value)
//                 Visibility(
//                   visible: controller.rideRequests[0].extraDetails != null
//                       ? controller
//                               .rideRequests[0].extraDetails!["productType"] !=
//                           null
//                       : false,
//                   child: Text(
//                     "Product Type: ${controller.rideRequests[0].extraDetails!["productType"]}",
//                     style: Theme.of(context).textTheme.bodyLarge,
//                   ).paddingSymmetric(horizontal: 16),
//                 ),
//               if (!controller.isBottomLoading.value)
//                 Visibility(
//                   visible: controller.rideRequests[0].extraDetails != null
//                       ? controller.rideRequests[0]
//                               .extraDetails!["dateTimeRequired"] ??
//                           false
//                       : false,
//                   child: Text(
//                     controller.rideRequests[0].extraDetails != null
//                         ? controller.rideRequests[0]
//                                     .extraDetails!["dateTimeRequired"] ??
//                                 false
//                             ? "Time: ${controller.rideRequests[0].time.toString()}"
//                             : ""
//                         : "",
//                     style: Theme.of(context).textTheme.bodyLarge,
//                   ),
//                 ),
//               const SizedBox(
//                 height: 10,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Obx(() => PrimaryBtn(
//                       isActive: true,
//                       onPress: () {
//                         controller.onBid();
//                       },
//                       isLoading: false,
//                       height: 44,
//                       width: Get.width * 0.5,
//                       text: 'BID for BDT ${controller.offerPrice}')),

//                   //accept or skip
//                   SecondaryBtn(
//                       isActive: true,
//                       onPress: () {
//                         controller.onSkip();
//                         // debugPrint("Skip");
//                         // controller.isBottomLoading.value = true;
//                         // Future.delayed(const Duration(seconds: 10), () {
//                         //   controller.isBottomLoading.value = false;
//                         //   controller.mylocation("23.8244648,90.4174981");
//                         // });
//                       },
//                       isLoading: false,
//                       height: 44,
//                       width: Get.width * 0.38,
//                       text: 'Skip'),
//                 ],
//               ).paddingSymmetric(horizontal: 16, vertical: 5),
//               const SizedBox(
//                 height: 5,
//               )
//             ],
//           )),
//     );
//   }
// }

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
              Text(controller.loadingStatus.value.tr,
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(
                width: 16,
              ),
              LoadingAnimationWidget.fallingDot(color: primaryColor, size: 30),
            ],
          ),
        ));
  }
}






// Obx(() => controller.isOnline.value
//         ? ListView.builder(itemBuilder: (context, index) {
//             return Column(
//               children: [
//                 LoadingWidget(controller: controller),
//                 Skeletonizer(
//                     enabled: controller.isBottomLoading.value,
//                     child: Visibility(
//                         visible: controller.rideDetailsVisible.value,
//                         child: RideRequest(controller: controller))),
//               ],
//             );
//           })
//         : Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 Text("You are offline",
//                     style: Theme.of(context).textTheme.titleMedium),
//                 const Text(
//                   "Please go online to start receiving requests",
//                 ),
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 PrimaryBtn(
//                     isActive: true,
//                     onPress: () {
//                       controller.toggleStatus();
//                     },
//                     isLoading: false,
//                     height: 44,
//                     width: Get.width * 0.5,
//                     text: 'Go Online'),
//               ],
//             ),
//           ));