import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../global_controller.dart';
import '../../../routes/app_pages.dart';
import '../controllers/splashscreen_controller.dart';

class SplashscreenView extends GetView<SplashscreenController> {
  const SplashscreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final globalController = Get.find<GlobalController>();

    // Determine the initial route based on the JWT token.
    String determineInitialRoute() {
      if (globalController.jwtToken.isNotEmpty) {
        return Routes.HOME;
      } else {
        return Routes.SIGNUP;
      }
//return globalController.jwtToken.isNotEmpty&&globalController.user ? : Routes.SIGNUP;
    }

    // Start navigation logic after a delay.

    return Scaffold(
      body: Obx(() {
        if (!globalController.hasInternet.value) {
          return _noInternetWidget();
        } else if (globalController.isLoading.value) {
          return _loadedWidget();
        } else {
          Future.delayed(const Duration(seconds: 2), () {
            if (globalController.hasInternet.value) {
              if (!globalController.isLoading.value) {
                Get.offNamed(determineInitialRoute());
              }
            } else {
              Get.snackbar(
                  'No Internet', 'Please check your internet connection.',
                  snackPosition: SnackPosition.BOTTOM,
                  duration: const Duration(seconds: 5));
            }
          });
          return _loadedWidget();
        }
      }),
    );
  }

  Widget _noInternetWidget() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.wifi_off, size: 50, color: Colors.red),
          SizedBox(height: 16),
          Text(
            'No internet connection. Please check your network.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _loadedWidget() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/image/Tokhon Mobile Dekstop.png",
            height: 60,
          ),
          const SizedBox(width: 10),
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text(
              'তখন পার্টনার',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
