import 'package:get/get.dart';

class MyaccountController extends GetxController {
  final count = 0.obs;

  void increment() => count.value++;
}
