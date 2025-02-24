import 'package:get/get.dart';

import 'package:ridedriver/app/modules/home/controllers/driver_home_controller.dart';
import 'package:ridedriver/app/modules/home/controllers/passenger_home_controller_controller.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PassengerHomeController>(
      () => PassengerHomeController(),
    );
    Get.lazyPut<DriverHomeController>(
      () => DriverHomeController(),
    );
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
  }
}
