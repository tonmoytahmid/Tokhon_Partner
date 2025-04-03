import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../Theme/colors.dart';
import '../../../widgets/primary_btn.dart';
import '../controllers/manual_payment_controller.dart';

class ManualPaymentView extends GetView<ManualPaymentController> {
  const ManualPaymentView({super.key});
  @override
  Widget build(BuildContext context) {
    var amount = Get.arguments['amount'];
    return Scaffold(
        appBar: AppBar(
          title: const Text('Manual Payment'),
          centerTitle: true,
          titleTextStyle: Theme.of(context).textTheme.titleMedium,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Please make the payment of ৳$amount the following account below to top up your wallet",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // bank account / zazz Cash Number/ Easy Paysa. user will select method, enter the transaction id & then submit.
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Bkash/Nagad: 01710453236',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              // const Padding(
              //   padding: EdgeInsets.all(8.0),
              //   child: Text(
              //     'Bank Account: 1234567890',
              //     style: TextStyle(
              //       fontSize: 16,
              //       fontWeight: FontWeight.w500,
              //     ),
              //   ),
              // ),
              // const Padding(
              //   padding: EdgeInsets.all(8.0),
              //   child: Text(
              //     'Zazz Cash Number: 1234567890',
              //     style: TextStyle(
              //       fontSize: 16,
              //       fontWeight: FontWeight.w500,
              //     ),
              //   ),
              // ),
              // const Padding(
              //   padding: EdgeInsets.all(8.0),
              //   child: Text(
              //     'Easy Paisa: 1234567890',
              //     style: TextStyle(
              //       fontSize: 16,
              //       fontWeight: FontWeight.w500,
              //     ),
              //   ),
              // ),
              const SizedBox(
                height: 20,
              ),
              //select payment method
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Select the payment method',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // button type selection
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomDropdown<String>(
                  decoration: CustomDropdownDecoration(
                    closedBorder: Border.all(color: greyColor),
                    closedBorderRadius: const BorderRadius.all(
                      Radius.circular(8),
                    ),
                  ),
                  hintText: "Select the payment method",
                  items: <String>["Bkash", "Nagad"].map((String value) {
                    return value;
                  }).toList(),
                  onChanged: (String? value) {
                    controller.paymentMethod.value = value!;
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Enter the transaction ID',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Enter the transaction ID',
                  ),
                  onChanged: (value) {
                    controller.transactionId.value = value;
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Obx(() => PrimaryBtn(
                    text: "Submit",
                    isActive: true,
                    onPress: () {
                      controller.topUpRequest();
                    },
                    isLoading: controller.isLoading.value,
                    height: 54,
                    width: Get.width,
                  ))
            ],
          ).paddingSymmetric(horizontal: 16),
        ));
  }
}
