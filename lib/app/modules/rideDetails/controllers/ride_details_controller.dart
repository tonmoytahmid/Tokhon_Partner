import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../../../const/api_const.dart';
import '../../../global_controller.dart';
import '../../../model/ride_sharing_model.dart';
import '../../../routes/app_pages.dart'; // For jsonEncode and jsonDecode

class RideDetailsController extends GetxController {
  late Map<String, dynamic> searchArgs;
  RideSharingModel? ride;
  bool isBookingMode = Get.arguments['isBookingMode'];
  var rideId;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    if (isBookingMode) {
      ride = Get.arguments['ride'];
      searchArgs = Get.arguments['searchArgs'];
      isLoading.value = false;
    } else {
      rideId = Get.arguments['rideId'];
      getRideDetails();
    }
  }

  //get ride details
  Future<void> getRideDetails() async {
    EasyLoading.show(status: 'Loading...');
    final url = Uri.parse(
        '${ApiConst.baseUrl}${ApiConst.getRideSharingDetails}$rideId');
    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer ${Get.find<GlobalController>().jwtToken}',
        },
      );
      debugPrint(response.body);
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        ride = RideSharingModel.fromJson(jsonResponse['ride']);
        EasyLoading.dismiss();
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError('Failed to load ride details');
      }
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError('Failed to load ride details');
    } finally {
      isLoading.value = false;
    }
  }

  var seat = 1.obs;
  Future<void> requestRide() async {
    EasyLoading.show(status: 'Requesting ride...');
    // API Endpoint
    final url = Uri.parse('${ApiConst.baseUrl}${ApiConst.bookRideSharing}');

    // Prepare the body for the API request
    final requestBody = jsonEncode({
      "ride_sharing_id": ride!.id, // Replace with actual value if needed
      "passenger_id": Get.find<GlobalController>()
          .user
          .userId, // Replace with actual value if needed
      "requested_seats": seat.value,
      "pickup_point": {
        "lat": searchArgs['pickupPoint']['latitude'],
        "lng": searchArgs['pickupPoint']['longitude'],
        "address": searchArgs['from'],
      },
      "destination_point": {
        "lat": searchArgs['destination']['latitude'],
        "lng": searchArgs['destination']['longitude'],
        "address": searchArgs['to'],
      },
      "note": "I will arrive 5 minutes early.",
    });
    debugPrint(requestBody);
    try {
      // Send the POST request
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer ${Get.find<GlobalController>().jwtToken}',
          'Content-Type': 'application/json',
        },
        body: requestBody,
      );

      // Check the response status
      if (response.statusCode == 200) {
        EasyLoading.dismiss();
        EasyLoading.showSuccess('Ride requested successfully');
        Get.toNamed(Routes.CONFIRMRIDE);
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError('Failed to request ride');
        // Handle the failure here
      }
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError('Failed to request ride');
    }
  }
}
