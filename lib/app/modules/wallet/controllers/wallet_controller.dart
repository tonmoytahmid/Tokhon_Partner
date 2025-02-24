import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../../../const/api_const.dart';
import '../../../global_controller.dart';
import '../../../model/transaction_model.dart';

class WalletController extends GetxController {
  GlobalController globalController = Get.find<GlobalController>();
  var walletBalance = 0.0.obs;
  var transactions = <Transaction>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchWalletData();
  }

  fetchWalletData() async {
    isLoading(true);
    try {
      var walletBalanceFuture = getWalletBalance();
      var transactionsFuture = getTransactionHistory();

      // Fetch both APIs in parallel
      await Future.wait([walletBalanceFuture, transactionsFuture]);

      isLoading(false);
    } catch (e) {
      EasyLoading.showError('Error loading wallet data');
      isLoading(false);
    }
  }

  Future<void> getWalletBalance() async {
    try {
      var response = await http.get(
        Uri.parse('${ApiConst.baseUrl}${ApiConst.walletBalance}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${globalController.jwtToken}',
        },
      );
      if (response.statusCode == 200) {
        walletBalance.value = double.parse(
            json.decode(response.body)['wallet_balance'].toString());
        globalController.user.walletBalance = walletBalance.value;
        globalController.setUser(globalController.user);
      } else {
        throw Exception('Failed to fetch wallet balance');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> getTransactionHistory() async {
    try {
      var response = await http.get(
        Uri.parse('${ApiConst.baseUrl}${ApiConst.transactions}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${globalController.jwtToken}',
        },
      );
      if (response.statusCode == 200) {
        var data = json.decode(response.body)['transactions'] as List;
        transactions.value =
            data.map((json) => Transaction.fromJson(json)).toList();
      } else {
        throw Exception('Failed to fetch transaction history');
      }
    } catch (e) {
      rethrow;
    }
  }
}
