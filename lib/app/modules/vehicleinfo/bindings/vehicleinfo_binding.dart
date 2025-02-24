import 'package:get/get.dart';

import '../../addvehicle/controllers/addvehicle_controller.dart';

class VehicleinfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddvehicleController>(
      () => AddvehicleController(),
    );
  }
}
