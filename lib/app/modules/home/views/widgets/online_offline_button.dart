import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';

import '../../controllers/driver_home_controller.dart';

class OnlineOfflinePage extends StatelessWidget {
  const OnlineOfflinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final DriverHomeController controller = Get.find<DriverHomeController>();

    return Center(
      child: Obx(() {
        return GestureDetector(
          onTap: () {
            controller.toggleStatus();
          },
          child: Container(
            width: 200,
            height: 50,
            decoration: BoxDecoration(
              color: secondaryColor,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Stack(
              children: [
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeIn,
                  left: controller.isOnline.value ? 0 : 100,
                  child: Container(
                    width: 100,
                    height: 50,
                    decoration: BoxDecoration(
                      color: controller.isOnline.value
                          ? primaryColor
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      controller.isOnline.value ? 'Online'.tr : 'Offline'.tr,
                      style: const TextStyle(
                        color: whiteColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: !controller.isOnline.value,
                  child: Positioned(
                    left: 30,
                    top: 15,
                    child: Text(
                      'Online'.tr,
                      style: TextStyle(
                        color:
                            controller.isOnline.value ? whiteColor : greyColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: controller.isOnline.value,
                  child: Positioned(
                    right: 30,
                    top: 15,
                    child: Text(
                      'Offline'.tr,
                      style: TextStyle(
                        color:
                            !controller.isOnline.value ? whiteColor : greyColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
