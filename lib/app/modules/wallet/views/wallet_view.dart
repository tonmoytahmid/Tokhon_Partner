import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';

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
                  const BackAppBar(title: "Wallet"),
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
            const Text(
              'Tokhon partner Wallet',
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
            const Text('Transaction History',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (controller.transactions.isEmpty) {
                return const Text('No transactions found');
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.transactions.length,
                itemBuilder: (context, index) {
                  var transaction = controller.transactions[index];
                  return _buildTransactionTile(
                    icon: Icons.add_circle_outline,
                    title: transaction.description,
                    date: transaction.createdAt.toLocal().toString(),
                    amount: '৳${transaction.amount}',
                    paymentMethod: transaction.paymentMethod,
                    context: context,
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
