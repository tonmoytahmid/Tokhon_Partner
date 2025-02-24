import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:ridedriver/const/api_const.dart';
import '../../../services/socket_service.dart';
import '../../../global_controller.dart';
import '../../../model/normal_ride_request_model.dart';
import 'package:http/http.dart' as http;

import '../../../routes/app_pages.dart';
import '../../../widgets/primary_btn.dart';

class BidResponseController extends GetxController {
  final count = 0.obs;
  RxList<Bid> bids = <Bid>[].obs;
  var selectedIndex = Rxn<int>();

  // Access SocketServiceController instance
  final socketServiceController = Get.put(SocketServiceController());
  //Get.find<SocketServiceController>();
  final GlobalController globalController = Get.find<GlobalController>();
  void listenBidRequest(int rideRequestId) {
    socketServiceController.socket.emit(
        'joinRideRequest', rideRequestId); // Join the ride request channel

    socketServiceController.socket.on('newBid', (data) {
      try {
        Bid bid = Bid.fromJson(data);

        bids.add(bid);
        debugPrint('New bid: ${bid.rideRequestId}');
      } catch (e) {
        debugPrint('Error: $e');
      }
    });
  }

  void acceptBid() async {
    try {
      Bid acceptedBid = bids[selectedIndex.value!];

      // Calculate total service charge
      double totalServiceCharge =
          (acceptedBid.bidAmount * globalController.settings.serviceCharge!) /
              100;
      // Ensure user has enough balance to cover service charge
      debugPrint("totalServiceCharge : $totalServiceCharge");
      if (!globalController.hasSufficientFunds(totalServiceCharge.floor())) {
        Get.defaultDialog(
          title: '',
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset("assets/icon/sadwallet.png", height: 50, width: 50),
              const SizedBox(height: 16),
              const Text(
                'Insufficient Balance',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'You have to pay minimum service Charge $totalServiceCharge\$ in advance from you wallet.',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              PrimaryBtn(
                  text: "Topup Now",
                  isActive: true,
                  onPress: () {
                    Get.toNamed(Routes.ADDTOWALLET,
                        arguments: Routes.BID_RESPONSE);
                  },
                  isLoading: false,
                  height: 54,
                  width: Get.width)
            ],
          ),
          radius: 10.0,
        );

        return;
      }
      EasyLoading.show(status: "Loading..");
      var response =
          await http.post(Uri.parse(ApiConst.baseUrl + ApiConst.bidConfirm),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': "Bearer ${globalController.jwtToken}",
              },
              body: jsonEncode({
                "rideRequestId": acceptedBid.rideRequestId,
                "riderId": acceptedBid.riderId,
                "status": "accepted"
              }));
      debugPrint("response : ${response.body}");
      debugPrint("response : ${response.statusCode}");
      if (response.statusCode == 200) {
        EasyLoading.dismiss();
        EasyLoading.showSuccess("Ride booked Successfully");
        Get.offAllNamed(Routes.PAYMENT, arguments: {
          "rideRequestId": acceptedBid.rideRequestId,
          "amount": acceptedBid.bidAmount
        });
      } else {
        EasyLoading.showError("Failed. Try Again");
      }
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError("Failed. Try Again");
    }
  }

  @override
  void onClose() {
    // Unsubscribe from new bids when the controller is closed
    socketServiceController.socket.off('newBid', (data) {});
    super.onClose();
  }
}
