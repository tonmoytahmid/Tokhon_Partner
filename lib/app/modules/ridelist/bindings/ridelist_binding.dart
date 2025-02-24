import 'package:get/get.dart';

import '../controllers/ridelist_controller.dart';

class RidelistBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RidelistController>(
      () => RidelistController(),
    );
  }
}
