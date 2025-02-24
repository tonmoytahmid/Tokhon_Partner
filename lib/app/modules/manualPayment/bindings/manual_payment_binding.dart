import 'package:get/get.dart';

import '../controllers/manual_payment_controller.dart';

class ManualPaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManualPaymentController>(
      () => ManualPaymentController(),
    );
  }
}
