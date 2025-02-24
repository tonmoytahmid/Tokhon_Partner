import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';

import '../../../routes/app_pages.dart';
import '../controllers/confirmride_controller.dart';

class ConfirmrideView extends GetView<ConfirmrideController> {
  const ConfirmrideView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BackAppBar(),
        const SizedBox(
          height: 20,
        ),
        Image.asset("assets/image/car.png"),
        const SizedBox(
          height: 30,
        ),
        Text(
          "We send your request to \nthe driver",
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(
          height: 20,
        ),
        Text(
          "Your driver will wait only 5mints",
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(color: greyColor),
        ),
        const Expanded(child: SizedBox.shrink()),
        PrimaryBtn(
          isActive: true,
          onPress: () {
            Get.toNamed(Routes.VIEWRIDE);
          },
          isLoading: false,
          height: 54,
          width: Get.width,
          text: "View Ride",
        ),
        const SizedBox(
          height: 20,
        )
      ],
    ).paddingSymmetric(horizontal: 16, vertical: 10));
  }
}
