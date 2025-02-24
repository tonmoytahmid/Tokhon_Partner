import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../../const/api_const.dart';
import '../../../global_controller.dart';
import '../../../model/ride_sharing_model.dart';

class RidelistController extends GetxController {
  var rides = <RideSharingModel>[].obs; // List of ride-sharing options
  var isLoading = false.obs;
  var pickupPoint = {}.obs;
  var destination = {}.obs;
  String from = '';
  String to = '';
  var seat = 1.obs; // Default seat requirement
  var rideDate = ''.obs; // Date of the ride
  GlobalController globalController = Get.find<GlobalController>();
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments; // Receiving arguments from the previous page
    if (args != null) {
      pickupPoint.value = args['pickupPoint'];
      destination.value = args['destination'];
      seat.value = args['seat'];
      from = args['from'];
      to = args['to'];
      rideDate.value = args['rideDate'];
    }
    searchRideSharing(); // Search for ride-sharing options on page load
  }

  // Function to search for ride-sharing options
  Future<void> searchRideSharing({bool showLoader = true}) async {
    try {
      if (pickupPoint.isEmpty || destination.isEmpty) {
        Get.snackbar("Error", "Pickup or destination point is missing");
        return;
      }

      String queryParams = "?pickup_lat=${pickupPoint['latitude']}"
          "&pickup_lng=${pickupPoint['longitude']}"
          "&destination_lat=${destination['latitude']}"
          "&destination_lng=${destination['longitude']}"
          "&radius=5000"
          "&seats_required=$seat"
          "&ride_time=$rideDate";

      if (showLoader) EasyLoading.show(status: 'Searching for ride-sharing...');
      isLoading.value = true;

      var response = await http.get(
        Uri.parse(
            "${ApiConst.baseUrl}${ApiConst.searchRideSharing}$queryParams"),
        headers: {
          'Accept': 'application/json',
          'Authorization': "Bearer ${globalController.jwtToken}",
        },
      );

      if (showLoader) EasyLoading.dismiss();

      if (response.statusCode == 200) {
        var searchResult = jsonDecode(response.body)["rides"] as List;

        List<RideSharingModel> data = searchResult
            .map((e) => RideSharingModel.fromJson(e as Map<String, dynamic>))
            .toList();

        rides.assignAll(data);
      } else {
        Get.snackbar("Failed", "No ride-sharing options found");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to search ride-sharing: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Function to refresh ride-sharing list
  Future<void> refreshRideSharing() async {
    await searchRideSharing(showLoader: false); // No loader during refresh
  }
}
