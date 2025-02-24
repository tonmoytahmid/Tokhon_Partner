import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/global_controller.dart';

import '../../../../const/api_const.dart';
import 'package:http/http.dart' as http;

import '../../../routes/app_pages.dart';

class ManualPaymentController extends GetxController {
  var amount = Get.arguments['amount'];
  var paymentMethod = "".obs;
  var transactionId = "".obs;
  var isLoading = false.obs;

  void topUpRequest() async {
    if (paymentMethod.value == "") {
      Get.snackbar("Error", "Please select a payment method");
      return;
    }
    if (transactionId.value == "") {
      Get.snackbar("Error", "Please enter a transaction id");
      return;
    }
    try {
      isLoading.value = true;
      // Call the API to top up the wallet
      var response =
          await http.post(Uri.parse(ApiConst.baseUrl + ApiConst.walletTopUp),
              headers: {
                'Content-Type': 'application/json',
                'Authorization':
                    'Bearer ${Get.find<GlobalController>().jwtToken}'
              },
              body: jsonEncode({
                "amount": amount,
                "method": paymentMethod.value,
                "transactionId": transactionId.value
              }));
      if (response.statusCode == 201) {
        EasyLoading.showSuccess('Wallet topUp request send successfully');
        String? navigateTo = Get.arguments['navigateTo'];
        debugPrint("navigateTo : $navigateTo");
        if (navigateTo != null) {
          Get.back();
        } else {
          Get.offAllNamed(Routes.HOME);
        }
      } else {
        log("Failed to top up wallet: ${response.body} . status code: ${response.statusCode}");
        EasyLoading.showError('Failed to top up wallet');
      }
    } catch (e) {
      // EasyLoading.showError('Failed to top up wallet');
    } finally {
      isLoading.value = false;
    }
  }
}
