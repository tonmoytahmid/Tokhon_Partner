import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../const/api_const.dart';
import '../../../global_controller.dart';
import '../../../model/payment_method_model.dart';
import '../../../routes/app_pages.dart';
import 'package:http/http.dart' as http;

class PaymentController extends GetxController {
  var selectedIndex = Rxn<int>();
  int rideRequestId = 0;
  final globalController = Get.find<GlobalController>();
  List<PaymentMethodModel> paymentMethod = [
    PaymentMethodModel(name: "Wallet", image: "image", code: "wallet"),
    PaymentMethodModel(name: "Cash", image: "image", code: "cash"),
  ];
  var amount = 0.0.obs;
  void pay() async {
    try {
      Get.toNamed(Routes.PAYMENT);
      EasyLoading.show(status: "Loading..");

      // Make the API request to process the payment
      var response = await http.post(
        Uri.parse(ApiConst.baseUrl + ApiConst.payment),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer ${globalController.jwtToken}",
        },
        body: jsonEncode({
          "rideRequestId": rideRequestId,
          "paymentMethod": paymentMethod[selectedIndex.value!].code,
          "couponCode": "XYZ123"
        }),
      );

      debugPrint("response : ${response.body}");
      debugPrint("response : ${response.statusCode}");
      EasyLoading.dismiss();

      if (response.statusCode == 201) {
        EasyLoading.showSuccess("Ride booked successfully");
        await globalController.getWalletBalance();
        Get.offAllNamed(Routes.VIEWRIDE, arguments: rideRequestId);
      } else if (response.statusCode == 404) {
        // Display specific 404 message returned from the backend
        final message = jsonDecode(response.body)['message'];
        EasyLoading.showError(message ?? "Requested item not found.");
      } else if (response.statusCode == 402) {
        // Display specific 402 message for different balance issues
        final message = jsonDecode(response.body)['message'];
        EasyLoading.showInfo(
            message ?? "Insufficient balance. Please check your wallet.");
      } else if (response.statusCode == 500) {
        EasyLoading.showError("Server error. Please try again later.");
      } else {
        EasyLoading.showError("Failed to process payment. Please try again.");
      }
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError(
          "Payment failed due to network error. Please try again.");
      debugPrint("Exception: $e");
    }
  }
}
