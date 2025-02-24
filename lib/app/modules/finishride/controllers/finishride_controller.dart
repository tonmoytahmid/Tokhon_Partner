import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../../const/api_const.dart';
import '../../../global_controller.dart';
import '../../../model/normal_ride_request_model.dart';
import '../../../routes/app_pages.dart';

class FinishrideController extends GetxController {
  RxDouble rating = 5.0.obs;
  late NormalRideRequest rideInfo;

  TextEditingController reviewController = TextEditingController();

  void submitRating() async {
    try {
      EasyLoading.show(status: "Submiting rating..");
      var response = await http.post(
        Uri.parse(ApiConst.baseUrl + ApiConst.rating),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer ${Get.find<GlobalController>().jwtToken}"
        },
        body: jsonEncode({
          'rideRequestId': rideInfo.id,
          'toUserId': rideInfo.userId,
          'rating': rating.value,
          'review': reviewController.text,
        }),
      );

      if (response.statusCode == 201) {
        EasyLoading.dismiss();
        EasyLoading.showSuccess("Rating added",
            duration: const Duration(seconds: 2));
        Get.offAllNamed(Routes.HOME);
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError("Failed to submit",
            duration: const Duration(seconds: 2));
        Get.snackbar("Error", "Failed to submit rating");
      }
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError("Failed to submit",
          duration: const Duration(seconds: 2));
      Get.snackbar("Error", "An error occurred: $e");
    }
  }
}
