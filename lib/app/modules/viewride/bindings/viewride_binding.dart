import 'package:get/get.dart';

import '../controllers/viewride_controller.dart';

class ViewrideBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ViewrideController>(
      () => ViewrideController(),
    );
  }
}
