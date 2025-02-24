import 'package:get/get.dart';

import '../controllers/addtowallet_controller.dart';

class AddtowalletBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddToWalletController>(
      () => AddToWalletController(),
    );
  }
}
