import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/modules/rideDetails/views/widgets/car_details.dart';
import 'package:ridedriver/app/modules/rideDetails/views/widgets/contact_driver.dart';
import 'package:ridedriver/app/modules/rideDetails/views/widgets/destination_info.dart';
import 'package:ridedriver/app/modules/rideDetails/views/widgets/ride_price.dart';
import 'package:ridedriver/app/modules/rideDetails/views/widgets/seat_info.dart';
import 'package:ridedriver/app/modules/rideDetails/views/widgets/driver_profile.dart';
import 'package:ridedriver/app/services/formatdate.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import '../controllers/ride_details_controller.dart';
import 'widgets/confirm_details_bottom.dart';

class RideDetailsView extends GetView<RideDetailsController> {
  const RideDetailsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BackAppBar(),
            Obx(
              () => controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                      children: [
                        Text(
                          formatDateTime(controller.ride!.rideTime!),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        RidePrice(
                          price: controller.ride!.perSeatPrice.toString(),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        DestinationInfo(
                          pickUpPoint: controller.ride!.pickupPoint!.address,
                          destination:
                              controller.ride!.destinationPoint!.address,
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        DriverProfile(
                          name: controller.ride!.driver!.name!,
                          rating: controller.ride!.driver!.rating ?? 0,
                          image: controller.ride!.driver!.profilePicture!,
                          id: controller.ride!.driver!.userId,
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        ContactDriver(
                            number: controller.ride!.driver!.phoneNumber!),
                        const SizedBox(
                          height: 10,
                        ),
                        const Divider(
                          color: lightGreyColor,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        SeatInfo(
                          availableSeat:
                              controller.ride!.availableSeats.toString(),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Divider(
                          color: lightGreyColor,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        CarDetails(
                          vehicleModel: controller.ride!.vehicle,
                          vehicleColor: "Red",
                          vehicleNumber: controller.ride!.vehicleNumber,
                        ),
                        // add space as much as posible
                        const SizedBox(
                          height: 100,
                        ),
                        // add book controller.ride
                        Visibility(
                          visible: controller.isBookingMode,
                          child: PrimaryBtn(
                            isActive: true,
                            onPress: () {
                              confirmDetails(context, controller.ride!);
                            },
                            isLoading: false,
                            height: 54,
                            width: Get.width,
                            text: "Request for ride",
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
            )
          ],
        ).paddingSymmetric(horizontal: 16),
      ),
    );
  }
}
