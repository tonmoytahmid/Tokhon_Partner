import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import '../controllers/addtowallet_controller.dart';

class AddToWalletView extends GetView<AddToWalletController> {
  const AddToWalletView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const BackAppBar(
                title: "Add to Wallet",
              ),
              _buildBalanceCard(),
              const SizedBox(height: 16),
              _buildAmountButtons(),
              const SizedBox(height: 16),
              PrimaryBtn(
                  text: "Payment".tr,
                  isActive: true,
                  onPress: () {
                    controller.topUp();
                  },
                  isLoading: false,
                  height: 54,
                  width: Get.width)
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: controller.topUpController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                  hintText: "৳100",
                  hintStyle:
                      TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              onChanged: (value) {
                final sanitizedValue = value.replaceAll(RegExp(r'[^\d.]'), '');

                if (sanitizedValue.isNotEmpty &&
                    double.tryParse(sanitizedValue) != null) {
                  controller.setTopUpValue(double.parse(sanitizedValue));

                  controller.topUpController.value = TextEditingValue(
                    text: "৳ $sanitizedValue",
                    selection: TextSelection.collapsed(
                      offset: sanitizedValue.length + 2,
                    ),
                  );
                }
                // Sanitize the input value
                // final sanitizedValue = value.replaceAll(RegExp(r'[^\d.]'), '');
                // if (sanitizedValue.isNotEmpty &&
                //     double.tryParse(sanitizedValue) != null) {
                //   controller.setTopUpValue(double.parse(sanitizedValue));
                // }
              },
            ),
            Text(
              'Available balance: ৳${controller.balance.value}',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountButtons() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: controller.amounts.map((amount) {
        return Obx(() => ChoiceChip(
              label: Text('৳$amount'),
              selected: controller.topUpValue.value == amount,
              onSelected: (selected) {
                if (selected) {
                  controller.updateTopUpAmount(amount);
                }
              },
            ));
      }).toList(),
    );
  }
}
