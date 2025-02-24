import 'package:get/get.dart';

import '../controllers/confirmride_controller.dart';

class ConfirmrideBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConfirmrideController>(
      () => ConfirmrideController(),
    );
  }
}
