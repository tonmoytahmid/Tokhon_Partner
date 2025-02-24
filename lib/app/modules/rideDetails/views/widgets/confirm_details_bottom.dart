import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/modules/rideDetails/controllers/ride_details_controller.dart';
import 'package:ridedriver/app/services/formatdate.dart';

import '../../../../Theme/colors.dart';
import '../../../../model/ride_sharing_model.dart';
import '../../../../widgets/primary_btn.dart';

Future<dynamic> confirmDetails(BuildContext context, RideSharingModel ride) {
  RideDetailsController controller = Get.find<RideDetailsController>();
  return Get.bottomSheet(Container(
    decoration: const BoxDecoration(
      color: whiteColor,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
    ),
    height: Get.height * 0.5,
    child: SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 10),
          Text("Ride Details", style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          const Divider(
            color: lightGreyColor,
          ),
          const SizedBox(height: 10),
          // add pickup & drop destination, pickup time, car type, car number , driver name, price according to seat ammount
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: Get.width * 0.5,
                child: ListTile(
                  title: const Text("Pickup"),
                  subtitle: Text(ride.pickupPoint!.address),
                ),
              ),
              SizedBox(
                width: Get.width * 0.5,
                child: ListTile(
                  title: const Text("Drop"),
                  subtitle: Text(ride.destinationPoint!.address),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: Get.width * 0.5,
                child: ListTile(
                  title: const Text("Pickup Time"),
                  subtitle: Text(formatDateTime(ride.rideTime!)),
                ),
              ),
              //add seat price according to seat amount
              SizedBox(
                  width: Get.width * 0.5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,

                    children: [
                      Obx(() => Text(
                          "Seat Price:Tk: ${double.parse(ride.perSeatPrice!) * controller.seat.value}")),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              if (controller.seat.value > 1) {
                                controller.seat.value--;
                              }
                            },
                          ),
                          Obx(() => Text(controller.seat.toString())),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              debugPrint(
                                  "ride.availableSeats: ${ride.availableSeats}");
                              debugPrint(
                                  "seat.value: ${controller.seat.value}");

                              //add logic that user can't book more than available seat
                              if (controller.seat.value <
                                  ride.availableSeats!) {
                                controller.seat.value++;
                              }
                            },
                          ),
                        ],
                      ),
                    ],

                    // add seat price according to seat amount make simple
                    //give option to user to increase & decrease seat & price will be updated

                    //create option to increase & decrease seat show the price
                  )),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: Get.width * 0.5,
                child: ListTile(
                  title: const Text("Vehicle Model"),
                  subtitle: Text(ride.vehicle!),
                ),
              ),
              SizedBox(
                width: Get.width * 0.5,
                child: ListTile(
                  title: const Text("Vehicle Number"),
                  subtitle: Text(ride.vehicleNumber!),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          // add book ride button
          PrimaryBtn(
            isActive: true,
            onPress: () {
              controller.requestRide();
            },
            isLoading: false,
            height: 54,
            width: Get.width,
            text: "Book Ride",
          ).paddingSymmetric(horizontal: 16),
        ],
      ),
    ),
  ));
}
