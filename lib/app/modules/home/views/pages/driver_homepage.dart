import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/modules/home/controllers/driver_home_controller.dart';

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
        ? Stack(
            children: [
              SingleChildScrollView(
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
                  ],
                ),
              )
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
            physics: NeverScrollableScrollPhysics(),
            itemCount: controller.isBottomLoading.value
                ? 0
                : controller.rideRequests.length,
            itemBuilder: (context, index) {
              final ride = controller.isBottomLoading.value
                  ? null
                  : controller.rideRequests[index];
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
                    index: index,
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
                        child: Obx(
                          () => PrimaryBtn(
                            isActive: true,
                            onPress: () {
                              controller.onBid(index);
                            },
                            isLoading: false,
                            height: 44,
                            width: double.infinity,
                            text: "bid_for_bdt".trParams({
                              "amount":
                                  controller.priceControllers[index].value.text
                            }),
                          ),
                        )),
                  ),

                  const SizedBox(height: 5),
                ],
              );
            },
          )),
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
              Text(controller.loadingStatus.value.tr,
                  textAlign: TextAlign.center,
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
