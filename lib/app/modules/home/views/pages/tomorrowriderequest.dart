import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/modules/home/controllers/driver_home_controller.dart';
import 'package:ridedriver/app/routes/app_pages.dart';
import 'package:ridedriver/app/widgets/offer_price/offer_price.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import 'package:ridedriver/app/widgets/ride_info_card.dart';
import 'package:ridedriver/const/const.dart';
import 'package:ridedriver/utils.dart';

class Tomorrowriderequest extends StatelessWidget {
  String? departureLocation;
  String? arrivalLocation;
  String? price;
  String? driverName;
  double? driverRating;
  String? driverpic;
  VoidCallback? onTap;

  final DriverHomeController controller;

  Tomorrowriderequest({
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
            return SizedBox.shrink(); // or loading spinner
          }

          // ✅ Filter only tomorrow’s rides
          final tomorrow = DateTime.now().add(Duration(days: 1));

          final sortedRides = controller.rideRequests.where((ride) {
            if (ride.time == null) return false;
            final rideTime = ride.time!;
            return rideTime.year == tomorrow.year &&
                rideTime.month == tomorrow.month &&
                rideTime.day == tomorrow.day;
          }).toList()
            ..sort((a, b) => a.time!.compareTo(b.time!));

          if (sortedRides.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: Text(
                  "No rides scheduled for tomorrow.".tr,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: sortedRides.length,
            itemBuilder: (context, index) {
              final ride = sortedRides[index];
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
                        // Text("Offer_form_Customer".tr,
                        //     style: Theme.of(context).textTheme.bodyMedium),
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
                        //         controller:
                        //             controller.priceControllers[originalIndex],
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
                        OfferPrice(index: originalIndex),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (!controller.isBottomLoading.value)
                              Row(
                                children: [
                                  Visibility(
                                    visible:
                                        (ride.extraDetails?["outsideCity"] ??
                                                false) ==
                                            true,
                                    child: Text(
                                      (ride.extraDetails?["outsideCity"] ??
                                              false)
                                          ? "Outside City"
                                          : "Inside City",
                                      style:
                                          Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Visibility(
                                    visible:
                                        (ride.extraDetails?["labourRequired"] ??
                                                false) ==
                                            true,
                                    child: Text(
                                      "${ride.extraDetails?["labourNeed"] ?? 0} Labour Required",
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
                            visible: ride.extraDetails?["productType"] != null,
                            child: Text(
                              "Product Type: ${ride.extraDetails?["productType"] ?? ''}",
                              style: Theme.of(context).textTheme.bodyLarge,
                            ).paddingSymmetric(horizontal: 16),
                          ),
                        if (!controller.isBottomLoading.value)
                          Visibility(
                            visible: (ride.extraDetails?["dateTimeRequired"] ??
                                    false) ==
                                true,
                            child: Text(
                              "Time: ${ride.time.toString()}",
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
                                  controller.onBid(originalIndex);
                                  Navigator.of(context).pop();
                                  Get.offAllNamed(Routes.HOME, arguments: 2);
                                },
                                isLoading: false,
                                height: 44,
                                width: double.infinity,
                                text: "bid_for_bdt".trParams({
                                  "amount": controller
                                      .priceControllers[originalIndex]
                                      .value
                                      .text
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
      ),
    );
  }
}
