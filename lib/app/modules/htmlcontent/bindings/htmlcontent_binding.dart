import 'package:get/get.dart';

import '../controllers/htmlcontent_controller.dart';

class HtmlcontentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HtmlcontentController>(
      () => HtmlcontentController(),
    );
  }
}
