import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ridedriver/app/global_controller.dart';
import 'package:ridedriver/const/api_const.dart';
import 'dart:convert';

import '../../../model/drivervehicles.dart';

class MyvehicleController extends GetxController {
  GlobalController globalController = Get.find<GlobalController>();
  var isLoading = true.obs;
  var vehicles = <DriverVehicle>[].obs;

  @override
  void onInit() {
    fetchVehicles();
    super.onInit();
  }

  void fetchVehicles() async {
    debugPrint("fetchVehicles");
    try {
      final response = await http.get(
        Uri.parse('${ApiConst.baseUrl}${ApiConst.driverVehicle}'),
        headers: {'Authorization': 'Bearer ${globalController.jwtToken}'},
      );
      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        vehicles.value = (jsonResponse as List)
            .map((vehicleJson) => DriverVehicle.fromJson(vehicleJson))
            .toList();

        isLoading(false);
        globalController.storeVehicles(vehicles);
      } else {
        debugPrint("body : ${response.body}");
        debugPrint("body : ${response.statusCode}");
        Get.snackbar("Failed", "Try Again");
      }
    } finally {
      isLoading(false);
    }
  }
}
