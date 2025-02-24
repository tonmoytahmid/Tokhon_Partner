import 'package:get/get.dart';

import '../controllers/myride_controller.dart';

class MyrideBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyrideController>(
      () => MyrideController(),
    );
  }
}
