import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/global_controller.dart';

import '../../../routes/app_pages.dart';

class AddToWalletController extends GetxController {
  TextEditingController topUpController = TextEditingController();
  var topUpValue = 0.0.obs;
  var balance = 555.obs;
  GlobalController globalController = Get.find<GlobalController>();
  @override
  void onInit() {
    super.onInit();
    // Bind the text controller to the observable
    ever(topUpValue, (value) {
      topUpController.text = '৳$value';
    });
    balance.value = globalController.user.walletBalance!.toInt();
  }

  @override
  void dispose() {
    topUpController.dispose();
    super.dispose();
  }

  void setTopUpValue(double value) {
    topUpValue.value = value;
  }

  final List<double> amounts = [
    500,
    1000,
    1500,
    2000,
    2500,
    3000,
  ];

  void updateTopUpAmount(double amount) {
    topUpValue.value = amount; // Correct update to topUpValue
  }

  void topUp() async {
    try {
      if (topUpValue.value <= 0) {
        Get.snackbar("Error", "Please enter a valid amount");
        return;
      }

      String? navigateTo = Get.arguments;
      debugPrint("navigateTo : $navigateTo");
      //if navigate to is not null then we have to back to that screen
      //after payment for that we off this screen so that from manual payment when we get.back()
      //we can go back to the same page.
      if (navigateTo != null) {
        Get.offNamed(Routes.MANUAL_PAYMENT,
            arguments: {"amount": topUpValue.value, "navigateTo": navigateTo});
      } else {
        Get.toNamed(Routes.MANUAL_PAYMENT,
            arguments: {"amount": topUpValue.value, "navigateTo": null});
      }
      //   EasyLoading.show(status: 'loading...');
      //   // Call the API to top up the wallet
      //   var response =
      //       await http.put(Uri.parse(ApiConst.baseUrl + ApiConst.walletBalance),
      //           headers: {
      //             'Content-Type': 'application/json',
      //             'Authorization': 'Bearer ${globalController.jwtToken}',
      //           },
      //           body: json.encode(
      //             {
      //               'amount': topUpValue.value,
      //               'description': 'Top up wallet',
      //             },
      //           ));
      //   EasyLoading.dismiss();
      //   if (response.statusCode == 200) {
      //     globalController.updateWalletBalance(topUpValue.value);
      //     Get.defaultDialog(
      //       title: '',
      //       content: Column(
      //         mainAxisSize: MainAxisSize.min,
      //         children: [
      //           const Icon(
      //             Icons.check_circle,
      //             color: primaryColor,
      //             size: 80,
      //           ),
      //           const SizedBox(height: 16),
      //           const Text(
      //             'Top Up Successful!',
      //             style: TextStyle(
      //               fontSize: 20,
      //               fontWeight: FontWeight.bold,
      //             ),
      //             textAlign: TextAlign.center,
      //           ),
      //           const SizedBox(height: 8),
      //           Text(
      //             'You\'ve successfully added \$ $topUpValue to your GoRide Wallet.',
      //             style: const TextStyle(fontSize: 16),
      //             textAlign: TextAlign.center,
      //           ),
      //           const SizedBox(height: 24),
      //           PrimaryBtn(
      //               text: "Done",
      //               isActive: true,
      //               onPress: () {
      // String? navigateTo = Get.arguments;
      // debugPrint("navigateTo : $navigateTo");
      // if (navigateTo != null) {
      //   Get.back();
      // } else {
      //   Get.offAllNamed(Routes.HOME);
      // }
      //               },
      //               isLoading: false,
      //               height: 54,
      //               width: Get.width)
      //         ],
      //       ),
      //       radius: 10.0,
      //     );
      //   } else {
      //     EasyLoading.showError('Failed to top up wallet');
      //   }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
