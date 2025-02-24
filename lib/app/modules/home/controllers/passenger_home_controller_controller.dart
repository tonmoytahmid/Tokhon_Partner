import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/model/services_model.dart';
import '../../../../const/api_const.dart';
import '../../../../const/const.dart';
import '../../../../const/services.dart';
import '../../../global_controller.dart';
import '../../../model/normal_ride_request_model.dart';
import '../../../model/service_vehicle_model.dart';
import '../../../routes/app_pages.dart';
import '../../../widgets/offer_price/offer_price_controller.dart';
import 'package:http/http.dart' as http;

class PassengerHomeController extends GetxController
    implements OfferPriceController {
  GlobalController globalController = Get.find<GlobalController>();
  TextEditingController fromController = TextEditingController();
  TextEditingController toController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController fareController = TextEditingController();
  TextEditingController recieverNameController = TextEditingController();
  TextEditingController recieverPhoneController = TextEditingController();
  TextEditingController recieverAddressController = TextEditingController();

  var selectedService = (-1).obs;
  RxInt selectedVehicle = (-1).obs;

  var selectedProductType = 0.obs;
  Map<String, double> pickupPoint = {};
  var isPickupSelected = false.obs;
  Map<String, double> destination = {};
  ServiceVehicle? vehicle;
  var serviceId = "";
  var vehicleType = "";
  var serviceType = "";
  RxDouble distance = 0.0.obs;
  var approximateFare = 0.obs;
  var distanceFare = 0.obs;
  DateTime? selectedDateTime;
  List<List<double>>? polylineCoordinates;
  var seat = 1.obs;
  Map<String, dynamic> extraDetails = {};
  var selectedButton = false.obs;
  var isLoading = false.obs;
  var isLabourRequired = false.obs;
  var labourNeed = 0.obs;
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
    if (pickup != null) {
      isPickupSelected.value = true;
    }
    pickupPoint = pickup ?? pickupPoint;
    destination = dest ?? destination;
  }

  calculateFare() async {
    if (pickupPoint.isNotEmpty && destination.isNotEmpty) {
      await getDistanceAndPolyline(); // Call API to fetch distance & polyline
      if (distance.value != 0 &&
          services[selectedService.value]
                  .vehicles![selectedVehicle.value]
                  .perKm !=
              0) {
        distanceFare.value = (distance.value *
                services[selectedService.value]
                    .vehicles![selectedVehicle.value]
                    .perKm)
            .toInt();
        approximateFare.value = distanceFare.value + (labourNeed.value * 900);
        fareController.text = approximateFare.value.toString();
      }
    }
  }

  addLavourCost() {
    approximateFare.value = distanceFare.value + (labourNeed.value * 900);
    fareController.text = approximateFare.value.toString();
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
        distance.value = result.totalDistanceValue! / 1000;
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
      if (selectedVehicle.value != -1) {
        if (vehicle!.labourAvailable! && labourNeed.value > 0) {
          extraDetails['labourRequired'] = true;
          extraDetails['labourNeed'] = labourNeed.value;
        }
        if (vehicle!.outsideCity) {
          if (vehicle!.outsideCity) {
            extraDetails['outsideCity'] = selectedButton.value;
          }
        }
        if (services[selectedService.value]
                .vehicles![selectedVehicle.value]
                .extraOptions!["productTypeRequired"] !=
            null) {
          extraDetails['productType'] = productTypes[selectedProductType.value];
        }
      }
      EasyLoading.show(status: 'loading...');
      isLoading.value = true;

      NormalRideRequest rideRequest = NormalRideRequest(
        id: 0,
        userId: globalController.user.userId,
        serviceId: services[selectedService.value].id,
        vehicleType: services[selectedService.value]
            .vehicles![selectedVehicle.value]
            .vehicleTypeId,
        pickupPoint: pickupPoint.isNotEmpty
            ? pickupPoint
            : {"latitude": 40.712776, "longitude": -74.005974},
        destination: destination.isNotEmpty
            ? destination
            : {"latitude": 40.712776, "longitude": -74.005974},
        time: selectedDateTime ?? DateTime.now(),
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

  @override
  void onInit() {
    super.onInit();
    getServices();
  }

  RxList<Service> services = <Service>[].obs;
  getServices() {
    services.value = globalController.services;
    isLoading.value = false;
  }

  @override
  TextEditingController priceController = TextEditingController();
  List<Map<String, String>> productTypes = [
    {
      "id": "1",
      "name": "Furniture",
      "description":
          "Includes items like chairs, tables, sofas, beds, and other household furniture."
    },
    {
      "id": "2",
      "name": "Electronics",
      "description":
          "Transportation of TVs, computers, appliances, and other electronic devices."
    },
    {
      "id": "3",
      "name": "Construction Materials",
      "description":
          "Cement, bricks, steel, pipes, and other materials for construction purposes."
    },
    {
      "id": "4",
      "name": "Perishable Goods",
      "description":
          "Includes fruits, vegetables, dairy products, and other items requiring timely delivery."
    },
    {
      "id": "5",
      "name": "Packaged Goods",
      "description":
          "Pre-packed boxes or containers, usually for retail or wholesale."
    },
    {
      "id": "6",
      "name": "Raw Materials",
      "description":
          "Includes items like cotton, timber, metals, or any unfinished goods used in production."
    },
    {
      "id": "7",
      "name": "Fragile Items",
      "description":
          "Glass, ceramics, or other delicate items requiring special handling."
    },
    {
      "id": "8",
      "name": "Industrial Equipment",
      "description":
          "Machinery or heavy equipment used in factories or industrial sites."
    },
    {
      "id": "9",
      "name": "Vehicles and Spare Parts",
      "description": "Transporting vehicles (like bikes) or spare parts."
    },
    {
      "id": "10",
      "name": "Clothing and Textiles",
      "description": "Bulk garments, rolls of fabric, and related materials."
    },
    {
      "id": "11",
      "name": "Agricultural Products",
      "description": "Grains, seeds, fertilizers, or farming equipment."
    },
    {
      "id": "12",
      "name": "Hazardous Materials",
      "description":
          "Chemicals, flammable goods, or other dangerous materials (subject to regulations)."
    },
    {
      "id": "13",
      "name": "Household Items",
      "description":
          "Personal belongings, small appliances, or general household items."
    },
    {
      "id": "14",
      "name": "Livestock",
      "description":
          "Transportation of live animals (requires specialized trucks)."
    },
    {
      "id": "15",
      "name": "Medical Supplies",
      "description":
          "Medicines, surgical equipment, and other healthcare-related items."
    },
    {
      "id": "16",
      "name": "Event Equipment",
      "description":
          "Transporting stage setups, lighting, speakers, and other event materials."
    },
    {
      "id": "17",
      "name": "Heavy Machinery",
      "description": "Cranes, forklifts, or other large-scale equipment."
    },
    {
      "id": "18",
      "name": "Bulk Liquids",
      "description":
          "Water, oil, chemicals, or other liquids requiring tanker transport."
    },
    {
      "id": "19",
      "name": "Refrigerated Goods",
      "description":
          "Frozen foods, pharmaceuticals, or other temperature-sensitive items."
    },
    {
      "id": "20",
      "name": "Miscellaneous Goods",
      "description": "Any items not classified above."
    },
  ];
}
