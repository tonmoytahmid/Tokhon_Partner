import 'package:get/get.dart';

import '../controllers/myvehicle_controller.dart';

class MyvehicleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyvehicleController>(
      () => MyvehicleController(),
    );
  }
}
