import 'package:get/get.dart';

import '../controllers/finishride_controller.dart';

class FinishrideBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FinishrideController>(
      () => FinishrideController(),
    );
  }
}
