import 'package:get/get.dart';

import '../controllers/addvehicle_controller.dart';

class AddvehicleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddvehicleController>(
      () => AddvehicleController(),
    );
  }
}
