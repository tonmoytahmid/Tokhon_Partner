import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';

class HomeController extends GetxController {
  var currentIndex = 1.obs;
  var isDriver = false.obs;
  static const appcastURL =
      'https://raw.githubusercontent.com/shamim748/tokhon_partner_version_control/refs/heads/main/update.xml';
  final upgrader = Upgrader(
    //debugDisplayAlways: true,
    storeController: UpgraderStoreController(
      onAndroid: () => UpgraderAppcastStore(appcastURL: appcastURL),
    ),
  );
}
