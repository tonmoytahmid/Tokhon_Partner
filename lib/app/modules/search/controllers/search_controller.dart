import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ridedriver/app/global_controller.dart';
import 'package:ridedriver/app/model/drivervehicles.dart';
import '../../../../const/api_const.dart';
import '../../../../const/const.dart';
import '../../../model/normal_ride_request_model.dart';
import '../../../model/service_vehicle_model.dart';
import '../../../model/services_model.dart';
import '../../../routes/app_pages.dart';
import '../../../widgets/offer_price/offer_price_controller.dart';

class SearchRideController extends GetxController
    implements OfferPriceController {
  GlobalController globalController = Get.find<GlobalController>();
  TextEditingController fromController = TextEditingController();
  TextEditingController toController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController fareController = TextEditingController();
  TextEditingController recieverNameController = TextEditingController();
  TextEditingController recieverPhoneController = TextEditingController();
  TextEditingController recieverAddressController = TextEditingController();
  //TODO: uncomment this line for fare calculation
  Service? service = Get.arguments['service'];
  ServiceVehicle? vehicle = Get.arguments['vehicle'];
  // Service? service;
  // ServiceVehicle? vehicle;
  DriverVehicle? driverVehicle;
  Map<String, double> pickupPoint = {};
  Map<String, double> destination = {};
  var serviceId = "";
  var vehicleType = "";
  var serviceType = "";
  double? distance;
  RxInt? approximateFare;
  DateTime? selectedDateTime; // Keep track of the original DateTime object
  List<List<double>>? polylineCoordinates;
  var seat = 1.obs;
  Map<String, dynamic> extraDetails = {};
  var selectedButton = false.obs;
  var isLoading = false.obs;
  var isLabourRequired = false.obs;
  @override
  final offerPrice = 0.0.obs;

  canContune() {
    if (pickupPoint.isEmpty ||
        destination.isEmpty ||
        (selectedDateTime == null) ||
        seat.value == 0 ||
        offerPrice.value == 0.0) {
      return false;
    }
    return true;
  }

  void selectButton(bool button) {
    selectedButton.value = button;
  }

  // Function to set pickup point and destination
  void setPickupAndDestination({
    Map<String, double>? pickup,
    Map<String, double>? dest,
  }) async {
    pickupPoint = pickup ?? pickupPoint;
    destination = dest ?? destination;
    if (pickupPoint.isNotEmpty && destination.isNotEmpty) {
      //TODO: uncomment this line for fare calculation
      // await getDistanceAndPolyline(); // Call API to fetch distance & polyline
      // if (distance != null && vehicle!.perKm != 0) {
      //   approximateFare = (distance! * vehicle!.perKm).toInt().obs;
      //   fareController.text = approximateFare.toString();
      // }
    }
  }

  // Function to get distance and polyline
  Future<void> getDistanceAndPolyline() async {
    try {
      if (pickupPoint.isEmpty || destination.isEmpty) {
        Get.snackbar("Error", "Pickup or destination point is missing");
        return;
      }
      PolylinePoints polylinePoints = PolylinePoints();
      PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
        googleApiKey: AppConst.mapApi,
        request: PolylineRequest(
          origin:
              PointLatLng(pickupPoint['latitude']!, pickupPoint['longitude']!),
          destination:
              PointLatLng(destination['latitude']!, destination['longitude']!),
          mode: TravelMode.driving,
          //wayPoints: [PolylineWayPoint(location: "Sabo, Yaba Lagos Nigeria")],
        ),
      );
      if (result.points.isNotEmpty) {
        // Convert PolylinePoints into list of lat-lng coordinate pairs
        polylineCoordinates = result.points
            .map((point) => [point.latitude, point.longitude])
            .toList();
        distance = result.totalDistanceValue! / 1000;
        // Log the output for verification
        debugPrint("Polyline coordinates: $polylineCoordinates");
        //distance
        debugPrint("Distance: ${result.totalDistanceValue}");
        debugPrint("Duration: ${result.totalDurationValue}");
        debugPrint("start address: ${result.startAddress}");
        debugPrint("end address: ${result.endAddress}");
        // Now you can use this list of coordinates as needed
      } else {
        Get.snackbar("Failed", "No polyline points found.");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch distance and polyline: $e");
    }
  }

  // Function to create a ride request
  void createRideRequest() async {
    try {
      if (serviceType == 'parcel') {
        extraDetails = {
          "recieverName": recieverNameController.text,
          "recieverPhone": recieverPhoneController.text,
          "recieverAddress": recieverAddressController.text
        };
      }
      if (vehicle != null) {
        if (vehicle!.labourAvailable!) {
          extraDetails['labourRequired'] = isLabourRequired.value;
        }
        if (vehicle!.outsideCity) {
          if (vehicle!.outsideCity) {
            extraDetails['outsideCity'] = selectedButton.value;
          }
        }
      }
      EasyLoading.show(status: 'loading...');
      isLoading.value = true;

      NormalRideRequest rideRequest = NormalRideRequest(
        id: 0,
        userId: globalController.user.userId,
        serviceId: serviceId.toString(),
        vehicleType: vehicleType.toString(),
        pickupPoint: pickupPoint.isNotEmpty
            ? pickupPoint
            : {"latitude": 40.712776, "longitude": -74.005974},
        destination: destination.isNotEmpty
            ? destination
            : {"latitude": 40.712776, "longitude": -74.005974},
        time: DateTime.now(),
        fare: fareController.text.isNotEmpty
            ? double.parse(fareController.text)
            : 0.0,
        extraDetails: extraDetails,
        status: 'pending',
        bids: [],
        userFcmToken: globalController.fcmToken,
        userNumber: globalController.user.phoneNumber.toString(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        driverId: null,
        driverFcmToken: null,
        pickupPlace: fromController.text,
        destinationPlace: toController.text,
        userName: globalController.user.name ?? "user name",
        userPic: globalController.user.profilePicture ?? "",
        userRating: globalController.user.rating ?? 0.0,
      );

      String jsonBody = jsonEncode(rideRequest.toJson());

      var response = await http.post(
        Uri.parse(ApiConst.baseUrl + ApiConst.createRide),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer ${globalController.jwtToken}",
        },
        body: jsonBody,
      );

      EasyLoading.dismiss();

      if (response.statusCode == 201) {
        NormalRideRequest rideRequestResult =
            NormalRideRequest.fromJson(jsonDecode(response.body));

        Get.toNamed(Routes.BID_RESPONSE, arguments: rideRequestResult);
      } else {
        Get.snackbar("Failed", "Failed to create ride request");
      }
    } catch (e) {
      Get.snackbar("Failed", "Failed to create ride request: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void createShareRide() async {
    try {
      if (pickupPoint.isEmpty ||
          destination.isEmpty ||
          selectedDateTime == null ||
          seat.value == 0 ||
          fareController.text.isEmpty) {
        //print which one is empty or null
        debugPrint("pickupPoint: $pickupPoint");
        debugPrint("destination: $destination");
        debugPrint("selectedDateTime: $selectedDateTime");
        debugPrint("seat: ${seat.value}");
        debugPrint("offerPrice: ${offerPrice.value}");
        Get.snackbar("Error", "Please fill all required fields");
        return;
      }
      EasyLoading.show(status: 'Creating ride...');
      var response = await http.post(
        Uri.parse('${ApiConst.baseUrl}/api/ridesharing'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
              'Bearer ${globalController.jwtToken}', // Add your JWT here
        },
        body: jsonEncode({
          "driver_id": globalController.user.userId,
          "vehicle": driverVehicle!.vehicleDetails.model,
          "vehicle_number": driverVehicle!.vehicleDetails.number,
          "available_seats": seat.value,
          "total_seats": seat.value,
          "per_seat_price": double.parse(fareController.text),
          "pickup_lat": pickupPoint['latitude'],
          "pickup_lng": pickupPoint['longitude'],
          "pickup_address": fromController.text,
          "destination_lat": destination['latitude'],
          "destination_lng": destination['longitude'],
          "destination_address": toController.text,
          "ride_time": selectedDateTime!.toIso8601String(),
          "polyline": polylineCoordinates
        }),
      );
      EasyLoading.dismiss();
      if (response.statusCode == 201) {
        EasyLoading.showSuccess('Ride created successfully');
        // Success response
        debugPrint("Ride created successfully: ${response.body}");
      } else {
        // Handle error response
        debugPrint(
            "Failed to create ride: ${response.statusCode} ${response.body}");
        EasyLoading.showError('Failed to create ride');
      }
    } catch (e) {
      debugPrint("Error creating ride: $e");
      EasyLoading.showError('Failed to create ride');
    }
  }

  void goToRideList() {
    if (pickupPoint.isEmpty ||
        destination.isEmpty ||
        dateController.text.isEmpty) {
      Get.snackbar("Error", "Please fill all required fields");
      return;
    }
// Convert to ISO 8601 format or any format needed
    String formattedDateTime =
        selectedDateTime!.toIso8601String(); // Example format

    // Prepare arguments for RidelistView
    Map<String, dynamic> searchArgs = {
      'pickupPoint': pickupPoint,
      'destination': destination,
      'from': fromController.text,
      'to': toController.text,
      'seat': seat.value,
      'rideDate': formattedDateTime, // Send formatted date string
    };

    Get.toNamed(Routes.RIDELIST, arguments: searchArgs);
  }

  @override
  TextEditingController priceController = TextEditingController();
}
