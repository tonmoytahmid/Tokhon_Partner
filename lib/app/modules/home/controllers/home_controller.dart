import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';

class HomeController extends GetxController {
  var currentIndex = 1.obs; // Default to Home tab
  var isDriver = false.obs;

  static const appcastURL =
      'https://raw.githubusercontent.com/shamim748/tokhon_partner_version_control/refs/heads/main/update.xml';

  final upgrader = Upgrader(
    storeController: UpgraderStoreController(
      onAndroid: () => UpgraderAppcastStore(appcastURL: appcastURL),
    ),
  );

  @override
  void onInit() {
    super.onInit();

    // Accept initial tab index passed from navigation
    int? passedIndex =
        Get.arguments ?? -1; // Default to -1 if no argument is passed
    if (passedIndex! >= 0 && passedIndex <= 2) {
      currentIndex.value = passedIndex;
    }
  }
}
