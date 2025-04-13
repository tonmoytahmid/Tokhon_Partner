import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/routes/app_pages.dart';
import 'package:ridedriver/app/widgets/custom_text_field.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import 'package:ridedriver/const/const.dart';

import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final translated = 'terms_agreement'.tr;
    final parts = translated.split(RegExp(r'@terms|@privacy'));
    return Scaffold(
        backgroundColor: whiteColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Login".tr,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              "We will text a message to verify your phone number".tr,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: greyColor),
            ),
            const SizedBox(
              height: 30,
            ),
            CustomTextField(
              keyboardType: TextInputType.phone,
              textController: controller.phoneController,
              text: "Phone Number".tr,
              icon: CountryCodePicker(
                onChanged: (value) {
                  controller.countryCode = value.dialCode!;
                },
                initialSelection: 'BD',
                padding: const EdgeInsets.all(10),
                favorite: const ['+39', 'FR'],
                showCountryOnly: false,
                showOnlyCountryWhenClosed: false,
                alignLeft: false,
                countryFilter: [
                  'BD',
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Obx(() => PrimaryBtn(
                isActive: true,
                onPress: () {
                  if (controller.phoneController.text.isNotEmpty &&
                      controller.countryCode.isNotEmpty) {
                    controller.sendOTP();
                  }
                },
                isLoading: controller.isLoading.value,
                height: 54,
                width: width)),
            const SizedBox(
              height: 15,
            ),
            // Text(
            //   "Or login with",
            //   style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            //         color: darkGreyColor,
            //       ),
            // ),
            // const SizedBox(
            //   height: 15,
            // ),
            // SecondaryBtn(
            //     icon: "assets/icon/google.png",
            //     text: "Continue with Google",
            //     isActive: true,
            //     onPress: () {
            //       controller.signInWithGoogle();
            //     },
            //     isLoading: false,
            //     height: 54,
            //     width: width),
            const SizedBox(
              height: 15,
            ),
            // RichText(
            //   textAlign: TextAlign.center,
            //   text: TextSpan(
            //       text: "joining our Apps means you agree with our",
            //       style: Theme.of(context).textTheme.bodySmall!.copyWith(
            //             color: greyColor,
            //           ),
            //       children: [
            //         TextSpan(
            //             text: " Terms of Service",
            //             style: TextStyle(color: primaryColor),
            //             recognizer: TapGestureRecognizer()
            //               ..onTap = () {
            //                 Get.toNamed(Routes.HTMLCONTENT, arguments: {
            //                   'title': 'Terms & Conditions',
            //                   'content': AppConst.termsOfService
            //                 });
            //               }),
            //         const TextSpan(
            //             text: " and", style: TextStyle(color: greyColor)),
            //         TextSpan(
            //             text: " Privacy Policy",
            //             recognizer: TapGestureRecognizer()
            //               ..onTap = () {
            //                 Get.toNamed(Routes.HTMLCONTENT, arguments: {
            //                   'title': 'Privacy Policy',
            //                   'content': AppConst.privacyPolicy
            //                 });
            //               },
            //             style: const TextStyle(color: primaryColor)),
            //       ]),
            // )
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: greyColor),
                children: [
                  TextSpan(text: parts[0]),
                  TextSpan(
                    text: "Terms of Service",
                    style: const TextStyle(color: primaryColor),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Get.toNamed(Routes.HTMLCONTENT, arguments: {
                          'title': 'Terms & Conditions',
                          'content': AppConst.termsOfService
                        });
                      },
                  ),
                  TextSpan(text: parts[1]),
                  TextSpan(
                    text: "Privacy Policy",
                    style: const TextStyle(color: primaryColor),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Get.toNamed(Routes.HTMLCONTENT, arguments: {
                          'title': 'Privacy Policy',
                          'content': AppConst.privacyPolicy
                        });
                      },
                  ),
                  TextSpan(text: parts.length > 2 ? parts[2] : ''),
                ],
              ),
            )
          ],
        ).paddingSymmetric(horizontal: 16));
  }
}
