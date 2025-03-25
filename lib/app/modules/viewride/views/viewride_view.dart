import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/modules/viewride/views/widgets/ride_info_bottom.dart';
import 'package:ridedriver/app/packages/draggable_sheet/dragable_sheet.dart';
import 'package:ridedriver/app/widgets/map.dart/poly_line_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../widgets/map.dart/polymap.dart';
import '../controllers/viewride_controller.dart';

class ViewrideView extends GetView<ViewrideController> {
  const ViewrideView({super.key});
  @override
  Widget build(BuildContext context) {
    var rideRequestId = Get.arguments;
    controller.listensocket(rideRequestId);
    controller.getRideDetails(rideRequestId);
    return SafeArea(
      child: Scaffold(
          body: Stack(
        children: [
          // Obx(() => Skeletonizer(
          //       enabled: controller.isLoading.value,
          //       child: controller.isLoading.value
          //           ? Container(
          //               height: 500,
          //             )
          //           : Column(
          //               children: [
          //                 Flexible(
          //                     //height: Get.height - 100,
          //                     child: controller.driver.isEmpty
          //                         ? GetBuilder<PolylineController>(
          //                             init: PolylineController(
          //                               driverLocation:
          //                                   "${controller.rideDetails.pickupPoint["latitude"]},${controller.rideDetails.pickupPoint["longitude"]}",
          //                               destinationLocation:
          //                                   "${controller.rideDetails.destination["latitude"]},${controller.rideDetails.destination["longitude"]}",
          //                               pickupLocation:
          //                                   "${controller.rideDetails.pickupPoint["latitude"]},${controller.rideDetails.pickupPoint["longitude"]}",
          //                             ),
          //                             builder: (controller) => const PolyMap(),
          //                           )
          //                         : GetBuilder<PolylineController>(
          //                             init: PolylineController(
          //                               destinationLocation:
          //                                   "${controller.driver["lat"]},${controller.driver["lng"]}",
          //                               pickupLocation:
          //                                   "${controller.rideDetails.pickupPoint["latitude"]},${controller.rideDetails.pickupPoint["longitude"]}",
          //                             ),
          //                             builder: (controller) => const PolyMap(),
          //                           )),
          //                 // Flexible(
          //                 //   //height: Get.height - 100,
          //                 //   child: controller.driver.isEmpty
          //                 //       ? PolyMap(
          //                 //           pickupLocation:
          //                 //               "${controller.rideDetails.pickupPoint["latitude"]},${controller.rideDetails.pickupPoint["longitude"]}",
          //                 //           destination:
          //                 //               "${controller.rideDetails.destination["latitude"]},${controller.rideDetails.destination["longitude"]}",
          //                 //         )
          //                 //       : PolyMap(
          //                 //           driverLocation:
          //                 //               "${controller.driver["lat"]},${controller.driver["lng"]}",
          //                 //           pickupLocation:
          //                 //               "${controller.rideDetails.pickupPoint["latitude"]},${controller.rideDetails.pickupPoint["longitude"]}",
          //                 //           destination:
          //                 //               "${controller.rideDetails.destination["latitude"]},${controller.rideDetails.destination["longitude"]}",
          //                 //           polyLineBuild: controller.polydrawn <= 1
          //                 //               ? true
          //                 //               : false,
          //                 //         ),
          //                 // ),
          //                 const SizedBox(height: 60)
          //               ],
          //             ),
          //     )),
          MyDraggableSheet(
              initialChildSize: 0.4,
              child: Obx(() => Skeletonizer(
                  enabled: controller.isLoading.value,
                  child: const RideInfoBottom())))
        ],
      )),
    );
  }
}
