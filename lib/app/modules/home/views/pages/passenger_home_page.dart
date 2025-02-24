import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/modules/home/views/widgets/services.dart';

import '../../controllers/passenger_home_controller_controller.dart';

class PassengerHomePage extends GetView<PassengerHomeController> {
  const PassengerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = Get.find<PassengerHomeController>();

    return SingleChildScrollView(
      child: Column(children: [
        SvgPicture.asset(
          "assets/image/home_banner.svg",
          height: 300,
          width: double.infinity,
          fit: BoxFit.fill,
        ),
        Column(
          children: [
            Text(
              "Our Services",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            const Services(),
            const SizedBox(height: 16),
          ],
        ).paddingSymmetric(horizontal: 16),
      ]),
    );
  }
}
