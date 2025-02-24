import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../model/normal_ride_request_model.dart';
import '../../../widgets/primary_btn.dart';
import '../controllers/bid_response_controller.dart';
import 'widgets/bid_response_item.dart';

class BidResponseView extends GetView<BidResponseController> {
  const BidResponseView({super.key});
  @override
  Widget build(BuildContext context) {
    NormalRideRequest rideRequestResult = Get.arguments;
    controller.listenBidRequest(rideRequestResult.id!);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bids',
            style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Obx(() => Column(
            children: [
              controller.bids.isEmpty
                  ? Skeletonizer(
                      enabled: controller.bids.isEmpty,
                      child: const BidRequestItem(
                          index: 0,
                          profilePic:
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcyI9Cvp53aaP9XeRn-ZKbJDH2QaWC72O26A&s",
                          name: "First Name",
                          carModel: "bid vehicle",
                          fare: "550"))
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: controller.bids.length,
                      itemBuilder: (context, index) {
                        Bid bid = controller.bids[index];
                        return BidRequestItem(
                          index: index,
                          profilePic: bid.profilePic,
                          name: bid.name,
                          carModel: bid.vehicle,
                          fare:
                              // added service charge also
                              "${bid.bidAmount + (bid.bidAmount * controller.globalController.settings.serviceCharge! / 100)}",
                        );
                      }),
              const Expanded(child: SizedBox.shrink()),
              PrimaryBtn(
                isActive: controller.selectedIndex.value != null,
                isLoading: false,
                text: "Confirm Bid",
                onPress: () => controller.acceptBid(),
                height: 54,
                width: Get.width * 0.9,
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          )),
    );
  }
}
