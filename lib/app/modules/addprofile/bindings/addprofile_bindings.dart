import 'package:get/get.dart';
import 'package:ridedriver/app/modules/addprofile/controllers/addprofile_controller.dart';



class AddprofileBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddprofileController>(
      () => AddprofileController(),
    );
  }
}
