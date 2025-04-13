import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';

import '../../../Theme/colors.dart';
import '../../../widgets/back_app_bar.dart';
import '../controllers/payment_controller.dart';

class PaymentView extends GetView<PaymentController> {
  const PaymentView({super.key});
  @override
  Widget build(BuildContext context) {
    var argument = Get.arguments;
    controller.amount.value = argument["amount"];
    controller.rideRequestId = argument["rideRequestId"];

    //Get.arguments;
    return Scaffold(
        body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BackAppBar().paddingOnly(top: 10),
          Text(
            "Select Payment Method".tr,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(
            height: 16,
          ),
          ListView.builder(
              shrinkWrap: true,
              itemCount: controller.paymentMethod.length,
              itemBuilder: (context, index) {
                return Obx(() => ListTile(
                      title: Text(controller.paymentMethod[index].name.tr),
                      trailing: Checkbox(
                        checkColor: primaryColor,
                        fillColor: WidgetStateProperty.all(whiteColor),
                        value: controller.selectedIndex.value == index
                            ? true
                            : false,
                        onChanged: (value) {
                          controller.selectedIndex.value = index;
                        },
                      ),
                    ));
              }),
          const Expanded(child: SizedBox.shrink()),
          Obx(() => PrimaryBtn(
              text: controller.selectedIndex.value != null
                  ? 'pay_with'.trParams({
                      'amount': controller.amount.value.toString(),
                      'method': controller
                          .paymentMethod[controller.selectedIndex.value!]
                          .name
                          .tr,
                    })
                  : 'pay_simple'.trParams({
                      'amount': controller.amount.value.toString(),
                    }),
              // text: controller.selectedIndex.value != null
              //     ? "Pay \$${controller.amount.value} via ${controller.paymentMethod[controller.selectedIndex.value!].name}"
              //     : "Pay \$${controller.amount.value}",
              isActive: controller.selectedIndex.value != null,
              onPress: () {
                controller.pay();
              },
              isLoading: false,
              height: 54,
              width: Get.width)),
          const SizedBox(
            height: 20,
          )
        ],
      ).paddingSymmetric(horizontal: 16),
    ));
  }
}
