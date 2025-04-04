// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/model/ride_sharing_model.dart';
import 'package:ridedriver/app/widgets/map.dart/poly_line_controller.dart';

import 'package:ridedriver/app/widgets/ride_info_card.dart';
import '../../../../widgets/map.dart/polymap.dart';
import '../../../../widgets/primary_btn.dart';
import '../../../../widgets/secondary.dart';
import '../../controllers/myride_controller.dart';

class MyRideTile extends StatelessWidget {
  final IconData pickupIcon;
  final IconData destinationIcon;
  final String pickupAddress;
  final String destinationAddress;
  final String amount;
  final String status;
  final bool? isShareRide;
  final String? driverName;
  final String time;
  final String? driverImageUrl;
  final double? driverRating;
  final int? totalSeat;
  final int? availableSeat;
  final List<RideSharingRequest?>? rideRequest;

  final Function()? onTap;
  final Function()? onCallTap;

  const MyRideTile({
    super.key,
    required this.pickupIcon,
    required this.destinationIcon,
    required this.pickupAddress,
    required this.destinationAddress,
    required this.amount,
    required this.status,
    this.driverName,
    required this.time,
    this.driverImageUrl,
    this.driverRating,
    this.onTap,
    this.onCallTap,
    this.totalSeat,
    this.availableSeat,
    this.rideRequest,
    this.isShareRide,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Get.width,
        padding: const EdgeInsets.all(16.0),
        margin: const EdgeInsets.only(bottom: 12.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              time,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(
              height: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: primaryColor,
                          child: Icon(pickupIcon, color: whiteColor, size: 16),
                        ),
                        Container(
                          width: 2,
                          height: 40,
                          color: Colors.grey.shade300,
                        ),
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: Colors.black,
                          child: Icon(destinationIcon,
                              color: whiteColor, size: 16),
                        ),
                      ],
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      // Add Flexible here
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  pickupAddress,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 20),
                              Text(
                                status,
                                style: const TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "Pickup point",
                            style: TextStyle(color: greyColor),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                // Add Flexible here for destinationAddress
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      destinationAddress,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 5),
                                    const Text(
                                      "Destination",
                                      style: TextStyle(color: greyColor),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 20),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade100,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  amount,
                                  style: TextStyle(
                                    color: Colors.green.shade800,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                isShareRide ?? false
                    ?
                    // seat boooked & requests
                    SeatRequestWidget(
                        totalSeat: totalSeat,
                        availableSeat: availableSeat,
                        rideRequest: rideRequest,
                      )
                    :
                    // driver profile
                    ProfileWidget(
                        driverImageUrl: driverImageUrl!,
                        driverName: driverName!,
                        driverRating: driverRating!,
                        onCallTap: onCallTap)
              ],
            ),
          ],
        ),
      ).paddingSymmetric(horizontal: 16, vertical: 8),
    );
  }
}

class SeatRequestWidget extends StatelessWidget {
  const SeatRequestWidget({
    super.key,
    required this.totalSeat,
    required this.availableSeat,
    this.rideRequest,
  });

  final int? totalSeat;
  final int? availableSeat;
  final List<RideSharingRequest?>? rideRequest;

  @override
  Widget build(BuildContext context) {
    int pendingRequest =
        rideRequest!.where((element) => element!.status == "pending").length;

    return Row(
      children: [
        ...List.generate(totalSeat! - availableSeat!, (index) {
          return Image.asset("assets/icon/car-seat-filled.png",
                  height: 30, width: 30)
              .paddingOnly(right: 5);
        }),
        ...List.generate(availableSeat!, (index) {
          return Image.asset("assets/icon/car-seat.png", height: 30, width: 30)
              .paddingOnly(right: 5);
        }),
        const SizedBox(width: 10),
        const Spacer(),
        PrimaryBtn(
          isActive: pendingRequest > 0 ? true : false,
          onPress: () {
            requestsSheet();
            debugPrint("Requests");
          },
          isLoading: false,
          height: 40,
          width: 120,
          text: pendingRequest <= 0 ? "Requests" : "Requests ($pendingRequest)",
        )
      ],
    );
  }

  Future requestsSheet() {
    final MyrideController controller = Get.find<MyrideController>();
    return Get.bottomSheet(Container(
      height: Get.height * 0.6,
      color: whiteColor,
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Pending Requests",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: rideRequest!.length,
              itemBuilder: (context, index) {
                final request = rideRequest![index];
                debugPrint("request: ${request!.status}");
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundImage: NetworkImage(
                                request.passenger!.profilePicture!),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  request.passenger!.name!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.star,
                                        color: Colors.amber, size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      request.passenger!.rating.toString(),
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.call, color: Colors.green),
                            onPressed: () {},
                          ),
                          // pickup location & destination
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        children: [
                          PickDest(
                              departureLocation: request.pickupPoint.address,
                              arrivalLocation:
                                  request.destinationPoint.address),
                          //seat  request & price
                          const Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "৳${request.fare ?? 0.0}",
                                style: const TextStyle(
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "Seat: ${request.requestedSeats}",
                                style: const TextStyle(
                                  color: greyColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      // accept & reject button
                      const SizedBox(
                        height: 8,
                      ),
                      // view on map text with link type
                      GestureDetector(
                        onTap: () {
                          Get.to(() => ViewOnMap(request: request));
                        },
                        child: const Text(
                          "View on map",
                          style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                        ).paddingOnly(right: 16),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      // accept & reject button
                      //  if (request.status == "pending")
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SecondaryBtn(
                            isLoading: false,
                            isActive: true,
                            onPress: () {
                              controller.updateRideRequestStatus(
                                  request.id!, "rejected");
                            },
                            text: "Reject",
                            height: 54,
                            width: Get.width * 0.4,
                          ).paddingOnly(right: 10),
                          PrimaryBtn(
                            isLoading: false,
                            isActive: true,
                            onPress: () {
                              controller.updateRideRequestStatus(
                                  request.id!, "accepted");
                            },
                            text: "Accept",
                            height: 54,
                            width: Get.width * 0.4,
                          ),
                        ],
                      )
                    ],
                  ).paddingSymmetric(horizontal: 16, vertical: 8),
                );
              },
            ),
          ),
        ],
      ),
    ));
  }
}

class ViewOnMap extends StatelessWidget {
  const ViewOnMap({
    super.key,
    required this.request,
  });

  final RideSharingRequest? request;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            GetBuilder(
                init: PolylineController(
                    pickupLocation:
                        "${request!.pickupPoint.lat},${request!.pickupPoint.lng}",
                    destinationLocation:
                        "${request!.destinationPoint.lat},${request!.destinationPoint.lng}"),
                builder: (controller) => PolyMap()),
            // PolyMap(
            //   pickupLocation:
            //       "${request!.pickupPoint.lat},${request!.pickupPoint.lng}",
            //   destination:
            //       "${request!.destinationPoint.lat},${request!.destinationPoint.lng}",
            //   polyLineBuild: true,
            // ),
            IconButton(
              // padding: const EdgeInsets.all(16),
              onPressed: () => Get.back(),
              icon:
                  const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
              style: ButtonStyle(
                shape: WidgetStateProperty.all(const CircleBorder()),
                backgroundColor:
                    WidgetStateProperty.all(Colors.black.withOpacity(0.5)),
                overlayColor:
                    WidgetStateProperty.all(Colors.black.withOpacity(0.8)),
              ),
            ).paddingAll(20),
          ],
        ),
      ),
    );
  }
}

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({
    super.key,
    required this.driverImageUrl,
    required this.driverName,
    required this.driverRating,
    required this.onCallTap,
  });

  final String driverImageUrl;
  final String driverName;
  final double driverRating;
  final Function()? onCallTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundImage: NetworkImage(driverImageUrl),
        ),
        const SizedBox(width: 10),
        SizedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                driverName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    driverRating.toString(),
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.call, color: Colors.green),
          onPressed: onCallTap,
        ),
      ],
    );
  }
}
