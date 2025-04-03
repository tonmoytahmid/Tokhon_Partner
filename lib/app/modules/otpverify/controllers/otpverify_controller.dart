import 'dart:async';
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
//import 'package:otp_pin_field/otp_pin_field.dart';
import 'package:ridedriver/app/global_controller.dart';
import 'package:ridedriver/app/model/user_model.dart';

import '../../../../const/api_const.dart';
import '../../../routes/app_pages.dart';

class OtpverifyController extends GetxController {
  RxInt start = 30.obs;
  // final otpPinFieldController = GlobalKey<OtpPinFieldState>();
  final GlobalController globalController = Get.find<GlobalController>();
  var isLoading = false.obs;
  Timer? timer;
  void startTimer() {
    const oneSec = Duration(seconds: 1);
    timer = Timer.periodic(oneSec, (timer) {
      if (start.value == 0) {
        timer.cancel();
      } else {
        start--;
      }
    });
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  void verifyOTP(String otp, String number) async {
    isLoading.value = true;
    String? fcmToken = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $fcmToken");
    //  try {
    var response = await http.post(
        Uri.parse(ApiConst.baseUrl + ApiConst.verifyOTP),
        body: jsonEncode(
            {"phone_number": number, "otp": otp, "push_token": fcmToken}),
        headers: {"Content-Type": "application/json"});
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      globalController.setJwtToken(data["token"]);
      UserModel user = UserModel.fromJson(data["user"]);
      await globalController.setUser(user);
      if (user.phoneNumber != null && user.name != null) {
        Future.delayed(const Duration(seconds: 1), () {
          Get.offAllNamed(Routes.HOME);
        });
      } else {
        Get.toNamed(Routes.EDITPROFILE,
            arguments: {"user": user, "authenticateBy": "phone"});
      }
    } else if (response.statusCode == 400) {
      Get.snackbar("Failed", jsonDecode(response.body)["message"]);
    }
    // } catch (e) {
    //   Get.snackbar("Failed", "Failed to verify OTP");
    // }
    isLoading.value = false;
    // otpPinFieldController.currentState!.clearOtp();
  }
}
