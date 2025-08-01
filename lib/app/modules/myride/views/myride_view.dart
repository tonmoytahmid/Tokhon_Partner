import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/services/formatdate.dart';
import 'package:ridedriver/const/const.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../Theme/colors.dart';
import '../../../model/normal_ride_request_model.dart';
import '../../../model/ride_sharing_model.dart';
import '../../../packages/easy_animated_tabbar/easy_animated_tabbar.dart';
import '../../../routes/app_pages.dart';
import '../controllers/myride_controller.dart';
import 'widgets/myride_tile.dart';

class MyrideView extends GetView<MyrideController> {
  const MyrideView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MyrideController());
    return Obx(() {
      return Column(
        children: [
          EasyAnimatedTab(
            minWidthOfItem: 40,
            deActiveItemColor: whiteColor,
            buttonTitles: [
              "Running".tr,
              "History".tr,
            ],
            activeItemColor: primaryColor,
            activeTextStyle: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: whiteColor, fontWeight: FontWeight.w600),
            deActiveTextStyle: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(fontWeight: FontWeight.w400),
            onSelected: (index) {
              controller.onTabChanged(index);
            },
          ).paddingOnly(bottom: 20),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${'Added bid.'.tr}\n',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.onRefresh,
              child: Skeletonizer(
                enabled: controller.isLoading.value,
                child: controller.isLoading.value
                    ? ListView(
                        children: List.generate(
                          5,
                          (index) => const MyRideTile(
                            driverName: "Loading...",
                            driverRating: 0,
                            driverImageUrl: AppConst.profilePic,
                            onTap: null,
                            pickupIcon: Icons.my_location_outlined,
                            destinationIcon: Icons.share_location_outlined,
                            pickupAddress: 'Loading...',
                            destinationAddress: 'Loading...',
                            time: 'Loading...',
                            amount: 'Loading...',
                            status: 'Loading...',
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: controller.currentTabIndex.value == 0
                            ? controller.ongoingRides.length
                            : controller.historyRides.length,
                        itemBuilder: (context, index) {
                          var ride = controller.currentTabIndex.value == 0
                              ? controller.ongoingRides[index]
                              : controller.historyRides[index];

                          if (ride is NormalRideRequest) {
                            return MyRideTile(
                              onTap: () {
                                if (controller.currentTabIndex.value == 0) {
                                  Get.toNamed(Routes.VIEWRIDE,
                                      arguments: ride.id);
                                } else {
                                  Get.toNamed(Routes.FINISHRIDE,
                                      arguments: ride);
                                }
                              },
                              driverImageUrl: ride.passenger?.profilePicture ??
                                  ride.userPic ??
                                  AppConst.profilePic,
                              driverName: ride.passenger?.name ??
                                  ride.userName ??
                                  'Unknown',
                              driverRating: ride.passenger?.rating ??
                                  ride.userRating ??
                                  0,
                              pickupIcon: Icons.my_location_outlined,
                              destinationIcon: Icons.share_location_outlined,
                              pickupAddress: ride.pickupPlace,
                              destinationAddress: ride.destinationPlace,
                              time: formatDateTime(ride.time!.toString()),
                              amount:
                                  '\$${(ride.fare ?? 0).toStringAsFixed(2)}',
                              status:
                                  controller.status[ride.status] ?? "Unknown",
                            );
                          } else if (ride is RideSharingModel) {
                            return MyRideTile(
                              onTap: () {
                                if (controller.currentTabIndex.value == 0) {
                                  Get.toNamed(Routes.RIDE_DETAILS, arguments: {
                                    'isBookingMode': false,
                                    'rideId': ride.id
                                  });
                                } else {
                                  Get.toNamed(Routes.FINISHRIDE,
                                      arguments: ride.id);
                                }
                              },
                              isShareRide: true,
                              availableSeat: ride.availableSeats,
                              totalSeat: ride.totalSeats,
                              rideRequest: ride.rideSharingRequests,
                              pickupIcon: Icons.my_location_outlined,
                              destinationIcon: Icons.share_location_outlined,
                              pickupAddress: ride.pickupPoint!.address,
                              destinationAddress:
                                  ride.destinationPoint!.address,
                              time: formatDateTime(ride.rideTime.toString()),
                              amount: '${(ride.fare ?? 0).toStringAsFixed(2)}',
                              status:
                                  controller.status[ride.status] ?? "Unknown",
                            );
                          } else if (ride is RideSharingRequest) {
                            return MyRideTile(
                              onTap: () {
                                if (controller.currentTabIndex.value == 0) {
                                  Get.toNamed(Routes.RIDE_DETAILS, arguments: {
                                    'isBookingMode': false,
                                    'rideId': ride.ride!.id
                                  });
                                } else {
                                  Get.toNamed(Routes.FINISHRIDE,
                                      arguments: ride.id);
                                }
                              },
                              driverImageUrl:
                                  ride.ride?.driver?.profilePicture ??
                                      AppConst.profilePic,
                              driverName: ride.ride?.driver?.name ?? 'Unknown',
                              driverRating:
                                  ride.ride?.driver?.rating?.toDouble() ?? 0,
                              pickupIcon: Icons.my_location_outlined,
                              destinationIcon: Icons.share_location_outlined,
                              pickupAddress: ride.pickupPoint.address,
                              destinationAddress: ride.destinationPoint.address,
                              time: formatDateTime(
                                  ride.ride!.rideTime.toString()),
                              amount: '${(ride.fare ?? 0).toStringAsFixed(2)}',
                              status:
                                  controller.status[ride.status] ?? "Unknown",
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
              ),
            ),
          ),
        ],
      );
    });
  }
}





// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:ridedriver/app/services/formatdate.dart';
// import 'package:ridedriver/const/const.dart';
// import 'package:skeletonizer/skeletonizer.dart';
// import '../../../Theme/colors.dart';
// import '../../../model/normal_ride_request_model.dart';
// import '../../../model/ride_sharing_model.dart';
// import '../../../packages/easy_animated_tabbar/easy_animated_tabbar.dart';
// import '../../../routes/app_pages.dart';
// import '../controllers/myride_controller.dart';
// import 'widgets/myride_tile.dart';

// class MyrideView extends GetView<MyrideController> {
//   const MyrideView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Get.put(MyrideController());
//     return Obx(() {
//       return Column(
//         children: [
//           EasyAnimatedTab(
//             minWidthOfItem: 40,
//             deActiveItemColor: whiteColor,
//             buttonTitles: [
//               "Running".tr,
//               "History".tr,
//             ],
//             activeItemColor: primaryColor,
//             activeTextStyle: Theme.of(context)
//                 .textTheme
//                 .bodyMedium!
//                 .copyWith(color: whiteColor, fontWeight: FontWeight.w600),
//             deActiveTextStyle: Theme.of(context)
//                 .textTheme
//                 .bodyMedium!
//                 .copyWith(fontWeight: FontWeight.w400),
//             onSelected: (index) {
//               controller.onTabChanged(index);
//             },
//           ).paddingOnly(bottom: 20),
//           Text.rich(
//             TextSpan(
//               children: [
//                 TextSpan(
//                   text: '${'Added bid.'.tr}\n',
//                   style: Theme.of(context)
//                       .textTheme
//                       .titleMedium!
//                       .copyWith(fontWeight: FontWeight.bold),
//                 ),
                
//               ],
//             ),
//             textAlign: TextAlign.center,
//           ),
//           Expanded(
//             child: RefreshIndicator(
//               onRefresh: controller.onRefresh,
//               child: Skeletonizer(
//                 enabled: controller.isLoading.value,
//                 child: controller.isLoading.value
//                     ? ListView(
//                         children: List.generate(
//                             5,
//                             (index) => const MyRideTile(
//                                   driverName: "Loading...",
//                                   driverRating: 0,
//                                   driverImageUrl: AppConst.profilePic,
//                                   onTap: null,
//                                   pickupIcon: Icons.my_location_outlined,
//                                   destinationIcon:
//                                       Icons.share_location_outlined,
//                                   pickupAddress: 'Loading...',
//                                   destinationAddress: 'Loading...',
//                                   time: 'Loading...',
//                                   amount: 'Loading...',
//                                   status: 'Loading...',
//                                 )),
//                       )
//                     : ListView.builder(
//                         itemCount: controller.currentTabIndex.value == 0
//                             ? controller.ongoingRides.length
//                             : controller.historyRides.length,
//                         itemBuilder: (context, index) {
//                           var ride = controller.currentTabIndex.value == 0
//                               ? controller.ongoingRides[index]
//                               : controller.historyRides[index];

//                           if (ride is NormalRideRequest &&
//                               ride.passenger != null) {
//                             // normal ride for driver
//                             return MyRideTile(
//                               onTap: () {
//                                 if (controller.currentTabIndex.value == 0) {
//                                   Get.toNamed(Routes.VIEWRIDE,
//                                       arguments: ride.id);
//                                 } else {
//                                   Get.toNamed(Routes.FINISHRIDE,
//                                       arguments: ride);
//                                 }
//                               },
//                               driverImageUrl: ride.passenger?.profilePicture ??
//                                   AppConst.profilePic,
//                               driverName: ride.passenger!.name!,
//                               driverRating: ride.passenger!.rating ?? 0,
//                               pickupIcon: Icons.my_location_outlined,
//                               destinationIcon: Icons.share_location_outlined,
//                               pickupAddress: ride.pickupPlace,
//                               destinationAddress: ride.destinationPlace,
//                               time: formatDateTime(ride.time!.toString()),
//                               amount: '\$${ride.fare ?? 0.toStringAsFixed(2)}',
//                               status: controller.status[ride.status] ??
//                                   "unknown".capitalizeFirst!,
//                             );
//                           } else if (ride is RideSharingModel) {
//                             // my ride sharing thread for driver
//                             debugPrint(ride.status);
//                             return MyRideTile(
//                               onTap: () {
//                                 if (controller.currentTabIndex.value == 0) {
//                                   Get.toNamed(Routes.RIDE_DETAILS, arguments: {
//                                     'isBookingMode': false,
//                                     'rideId': ride.id
//                                   });
//                                 } else {
//                                   Get.toNamed(Routes.FINISHRIDE,
//                                       arguments: ride.id);
//                                 }
//                               },
//                               isShareRide: true,
//                               availableSeat: ride.availableSeats,
//                               totalSeat: ride.totalSeats,
//                               rideRequest: ride.rideSharingRequests,
//                               pickupIcon: Icons.my_location_outlined,
//                               destinationIcon: Icons.share_location_outlined,
//                               pickupAddress: ride.pickupPoint!.address,
//                               destinationAddress:
//                                   ride.destinationPoint!.address,
//                               time: formatDateTime(ride.rideTime.toString()),
//                               amount: '${ride.fare ?? 0.toStringAsFixed(2)}',
//                               status: controller.status[ride.status] ??
//                                   "unknown".capitalizeFirst!,
//                             );
//                           } else if (ride is RideSharingRequest) {
//                             // ride sharing request that created by  passenger
//                             return MyRideTile(
//                               onTap: () {
//                                 if (controller.currentTabIndex.value == 0) {
//                                   Get.toNamed(Routes.RIDE_DETAILS, arguments: {
//                                     'isBookingMode': false,
//                                     'rideId': ride.ride!.id
//                                   });
//                                 } else {
//                                   Get.toNamed(Routes.FINISHRIDE,
//                                       arguments: ride.id);
//                                 }
//                               },
//                               driverImageUrl:
//                                   ride.ride!.driver!.profilePicture!,
//                               driverName: ride.ride!.driver!.name!,
//                               driverRating: ride.ride!.driver!.rating ?? 0,
//                               pickupIcon: Icons.my_location_outlined,
//                               destinationIcon: Icons.share_location_outlined,
//                               pickupAddress: ride.pickupPoint.address,
//                               destinationAddress: ride.destinationPoint.address,
//                               time: formatDateTime(
//                                   ride.ride!.rideTime.toString()),
//                               amount: '${ride.fare ?? 0.toStringAsFixed(2)}',
//                               status: controller.status[ride.status] ??
//                                   "unknown".capitalizeFirst!,
//                             );
//                           }
//                           return null;
//                         },
//                       ),
//               ),
//             ),
//           ),
//         ],
//       );
//     });
//   }
// }
