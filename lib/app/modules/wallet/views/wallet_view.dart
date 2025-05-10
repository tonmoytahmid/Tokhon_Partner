import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';
import 'package:ridedriver/utils.dart';

import '../../../routes/app_pages.dart';
import '../controllers/wallet_controller.dart';

class WalletView extends GetView<WalletController> {
  const WalletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  BackAppBar(title: "Wallet".tr),
                  _buildTopUpAmountCard(),
                  const SizedBox(height: 16),
                  _buildTransactionHistory(context: context),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopUpAmountCard() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            IconButton(
              onPressed: () => Get.toNamed(Routes.ADDTOWALLET),
              icon: const Icon(Icons.add_circle_outline,
                  size: 48, color: primaryColor),
            ),
            const SizedBox(height: 8),
            Obx(() => Text(
                  '৳${controller.walletBalance.value.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 32, fontWeight: FontWeight.bold),
                )),
            const SizedBox(height: 8),
            Text(
              'Tokhon partner Wallet'.tr,
              style: TextStyle(fontSize: 16, color: greyColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionHistory({required BuildContext context}) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Transaction History'.tr,
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (controller.transactions.isEmpty) {
                return Text('No transactions found'.tr);
              }
              return FutureBuilder<List<Map<String, String>>>(
                future:
                    Utils().translateAllTransactions(controller.transactions),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (!snapshot.hasData) {
                    return const Center(child: Text('Something went wrong'));
                  }

                  final translatedList = snapshot.data!;

                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: translatedList.length,
                    itemBuilder: (context, index) {
                      final data = translatedList[index];
                      return _buildTransactionTile(
                        icon: Icons.add_circle_outline,
                        title: data['title']!,
                        date: data['date']!,
                        amount: data['amount']!,
                        paymentMethod: data['paymentMethod']!,
                        context: context,
                      );
                    },
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionTile({
    required IconData icon,
    required String title,
    required String date,
    required String amount,
    required String paymentMethod,
    required BuildContext context,
  }) {
    return ListTile(
      //  leading: Icon(icon, size: 30, color: primaryColor),
      title: Text(
        title,
        maxLines: 1,
        softWrap: true,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        date,
        style:
            Theme.of(context).textTheme.bodyMedium!.copyWith(color: greyColor),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(paymentMethod, style: const TextStyle(color: greyColor)),
        ],
      ),
    );
  }
}
