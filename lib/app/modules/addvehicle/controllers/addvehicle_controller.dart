import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ridedriver/app/routes/app_pages.dart';

import '../../../../const/api_const.dart';
import '../../../global_controller.dart';
import '../../../model/drivervehicles.dart';
import '../../../services/upload_image.dart';

class AddvehicleController extends GetxController {
  var vehicleImage = "".obs;
  var plateNumber = ''.obs;
  var vehicleModel = ''.obs;
  var licenseNumber = ''.obs;
  var vehicleColor = ''.obs;
  var drivingLicenceImg = "".obs;
  var vehiclePaperImg = "".obs;
  var vehiclePicFront = "".obs;
  var vehicleTypes = <VehicleType>[].obs;
  var selectedVehicleTypeId = ''.obs;
  var isTypesLoading = true.obs;

  @override
  void onInit() {
    fetchVehicleTypes();
    super.onInit();
  }

  Future<void> pickImage(String imageType) async {
    try {
      EasyLoading.show(status: "Uploading..");
      String pickedImage = await picknupload() ?? "";
      debugPrint(pickedImage);
      if (imageType == 'drivingLicenceImg') {
        drivingLicenceImg.value = pickedImage;
      } else if (imageType == 'vehiclePaperImg') {
        vehiclePaperImg.value = pickedImage;
      } else if (imageType == 'vehiclePicFront') {
        vehiclePicFront.value = pickedImage;
      } else if (imageType == 'vehicle') {
        vehicleImage.value = pickedImage;
      }
      EasyLoading.dismiss();
      EasyLoading.showSuccess("Uploaded.",
          duration: const Duration(seconds: 2));
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError("Failed to upload.try again");
    }
  }

  void updatePlateNumber(String value) {
    plateNumber.value = value;
  }

  void updateColor(String value) {
    vehicleColor.value = value;
  }

  void updateVehicleModel(String value) {
    vehicleModel.value = value;
  }

  void fetchVehicleTypes() async {
    try {
      isTypesLoading(true);
      final response = await http.get(
        Uri.parse('${ApiConst.baseUrl}${ApiConst.vehicleTypes}'),
      );
      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body) as List;
        vehicleTypes.value = jsonResponse
            .map((vehicleTypeJson) => VehicleType.fromJson(vehicleTypeJson))
            .toList();
      } else {
        Get.snackbar("Error", "Failed to load vehicle types");
      }
    } finally {
      isTypesLoading(false);
    }
  }

  void selectVehicleType(String id) {
    selectedVehicleTypeId.value = id;
  }

  void createVehicle() async {
    debugPrint("submit");
    EasyLoading.show(status: "Adding vehicle..");
    if (validateFields()) {
      try {
        debugPrint("11111");
        // Create the vehicle model object
        DriverVehicle vehicle = DriverVehicle(
          vehicleTypeId: selectedVehicleTypeId.value,
          image: vehicleImage.value,
          documents: Documents(
            drivingLicense: drivingLicenceImg.value,
            drivingLicenceNumber: licenseNumber.value,
            nid: vehiclePaperImg.value,
            vehiclePicFront: vehiclePicFront.value,
          ),
          verified: false,
          vehicleDetails: VehicleDetails(
            number: plateNumber.value,
            model: vehicleModel.value,
            year: 2021, // Change this if you have the year field available
            color: vehicleColor.value,
          ),
          status: "pending",
        );

        // Convert to JSON
        String vehicleJson = json.encode(vehicle.toJson());

        // debugPrint("vehicleJson is $vehicleJson");
        // Make the API request
        final response = await http.post(
          Uri.parse('${ApiConst.baseUrl}${ApiConst.createVehicles}'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer ${Get.find<GlobalController>().jwtToken}',
          },
          body: vehicleJson,
        );
        debugPrint("4444");
        // debugPrint(response.body);
        // debugPrint(response.statusCode.toString());
        // Check response
        debugPrint(response.statusCode.toString());
        if (response.statusCode == 201) {
          debugPrint("5555");
          EasyLoading.dismiss();
          EasyLoading.showSuccess("Vehicle created successfully!");
          DriverVehicle vehicle =
              DriverVehicle.fromJson(json.decode(response.body));
          Get.back(result: vehicle);
          await Future.delayed(const Duration(seconds: 1));
          Get.offAllNamed(Routes.HOME);
        } else {
          debugPrint(response.statusCode.toString());
          debugPrint("66666");
          EasyLoading.dismiss();
          EasyLoading.showError(
              "Failed to create vehicle. status code: ${response.statusCode}");
        }
      } catch (e) {
        EasyLoading.dismiss();
        EasyLoading.showError("Failed to create vehicle. facing error. $e");
      }
    } else {
      EasyLoading.dismiss();
      EasyLoading.showError("Please Fill all field.");
    }
  }

  bool validateFields() {
    if (selectedVehicleTypeId.isEmpty) return false;
    if (vehicleImage.value.isEmpty) return false;
    if (plateNumber.isEmpty) return false;
    if (vehicleModel.isEmpty) return false;
    if (licenseNumber.isEmpty) return false;
    //  if (vehicleColor.isEmpty) return false;
    if (drivingLicenceImg.value.isEmpty) return false;
    if (vehiclePaperImg.value.isEmpty) return false;
    // if (vehiclePicFront.value.isEmpty) return false;
    return true;
  }
}

class VehicleType {
  final String id;
  final String name;

  VehicleType({required this.id, required this.name});

  factory VehicleType.fromJson(Map<String, dynamic> json) {
    return VehicleType(
      id: json['id'].toString(),
      name: json['name'],
    );
  }
}
