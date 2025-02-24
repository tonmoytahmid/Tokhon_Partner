import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pinput/pinput.dart';
//import 'package:otp_pin_field/otp_pin_field.dart';

import '../../../Theme/colors.dart';
import '../controllers/otpverify_controller.dart';

class OtpverifyView extends GetView<OtpverifyController> {
  const OtpverifyView({super.key});

  @override
  Widget build(BuildContext context) {
    final String number = Get.arguments;
    return Scaffold(
      body: Center(
          child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              "Verify Your OTP",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              "We text a message to verify your phone number",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: greyColor),
            ),
            const SizedBox(
              height: 30,
            ),
            Pinput(
              length: 4,
              onCompleted: (value) {
                controller.verifyOTP(value, number);
              },
            ),

            const SizedBox(
              height: 30,
            ),
            Obx(() => Visibility(
                visible: controller.start.value == 0,
                child: GestureDetector(
                    onTap: () {
                      //resend otp code
                      controller.start.value = 30;
                      controller.startTimer();
                    },
                    child: const Text("Resend OTP")))),
            Obx(() => Visibility(
                  visible: controller.isLoading.value,
                  child: LoadingAnimationWidget.fallingDot(
                      color: primaryColor, size: 30),
                ).paddingSymmetric(vertical: 5)),
            const SizedBox(
              height: 30,
            ),
            //you can resend code in timer add this.
            Obx(() =>
                Text("You can resend OTP in 00:${controller.start.value}")),
          ],
        ),
      )),
    );
  }
}
