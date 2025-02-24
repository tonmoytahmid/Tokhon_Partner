import 'package:get/get.dart';

import '../controllers/bid_response_controller.dart';

class BidResponseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BidResponseController>(
      () => BidResponseController(),
    );
  }
}
