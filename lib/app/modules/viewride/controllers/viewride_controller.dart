import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:pinput/pinput.dart';
//import 'package:otp_pin_field/otp_pin_field.dart';
import 'package:ridedriver/app/model/normal_ride_request_model.dart';
import 'package:ridedriver/app/routes/app_pages.dart';

import '../../../../const/api_const.dart';
import '../../../services/location_service.dart';
import '../../../services/socket_service.dart';
import 'package:http/http.dart' as http;

import '../../../global_controller.dart';
import '../../../widgets/map.dart/map_controller.dart';

class ViewrideController extends GetxController {
  var status = "ride_active".obs;
  var isLoading = true.obs;
  var polydrawn = 0;
  late NormalRideRequest rideDetails;
  bool isDriverView = false;
  RxMap<String, dynamic> driver = <String, dynamic>{}.obs;
  int rideRequestId = 0;
  GlobalController globalController = Get.find<GlobalController>();
  String? role;
  PolyMapController mapController = Get.put(PolyMapController());
  Rx<LastMessageModel> lastMessage =
      LastMessageModel(role: "", message: "", name: "").obs;
  final LocationController _locationController = LocationController();
  Timer? locationUpdateTimer;

  void locationUpdate() async {
    debugPrint("Getting location");
    //TODO : enable background location: facing error permission denied for all the time in background
    // _locationController.enableBackgroundMode();

    _locationController.getLocationStream().listen((location) async {
      if (locationUpdateTimer == null || !locationUpdateTimer!.isActive) {
        // Start a new periodic timer
        locationUpdateTimer =
            Timer.periodic(const Duration(seconds: 10), (timer) async {
          debugPrint(
              "Live Location: ${location.latitude} ${location.longitude}");
          if (status.value != "finished") {
            try {
              Map<String, dynamic> initialLocationUpdate = {
                "lat": location.latitude,
                "lng": location.longitude,
                "name": globalController.user.name,
                "userId": globalController.user.userId,
                "role": role,
                "rideRequestId": rideRequestId,
              };
              polydrawn++;
              driver(initialLocationUpdate);

              socketServiceController.socket
                  .emit('locationUpdate', initialLocationUpdate);
            } catch (e) {
              debugPrint(" can't update driver location");
            }
          }
        });
      }
    });
  }

  TextEditingController message = TextEditingController();

  // Access SocketServiceController instance
  final socketServiceController = Get.put(SocketServiceController());
  void listensocket(int rideRequestId) {
    this.rideRequestId = rideRequestId;

    // Join the ride request channel
    socketServiceController.socket.emit('joinRideRequest', rideRequestId);
    socketServiceController.socket.on('rideStatusUpdate', (data) {
      try {
        debugPrint('New rideStatusUpdate: $data');
        status(data["status"]);
        EasyLoading.showInfo(rideStatusMessage(),
            duration: const Duration(seconds: 5));
        if (status.value == 'ride_completed') {
          Get.offAllNamed(Routes.FINISHRIDE, arguments: rideDetails);
        }
      } catch (e) {
        debugPrint('Error rideRequest: $e');
      }
    });
    socketServiceController.socket.on('newMessage', (data) {
      try {
        debugPrint('New rideStatusUpdate: $data');
        lastMessage.value = LastMessageModel.fromJson(data);
      } catch (e) {
        debugPrint('Error rideRequest: $e');
      }
    });
  }

  void locationMessage() async {
    debugPrint("locationMessage");
    if (!isDriverView) {
      debugPrint("passenger listening driver location");
      Future.delayed(const Duration(seconds: 2), () {});
      socketServiceController.socket.on('locationUpdate', (data) {
        debugPrint("driver $data");
        try {
          driver(data);
          debugPrint("driver $role ${driver["lat"]}");
          debugPrint('New rideStatusUpdate: $data');
          polydrawn++;
          driver(data);
          if (mapController.mapController != null && polydrawn <= 1) {
            Future.delayed(const Duration(seconds: 2), () {
              mapController.mapController!.animateCamera(
                  CameraUpdate.newCameraPosition(CameraPosition(
                      target: LatLng(data["lat"], data["lng"]), zoom: 15)));
            });

            // isPolydrawn.value = false;
          }
        } catch (e) {
          debugPrint('Error rideRequest: $e');
        }
      });
    }
  }

  void sendMessage() async {
    if (message.text.isNotEmpty) {
      try {
        var response = await http.post(
            Uri.parse(ApiConst.baseUrl + ApiConst.rideNewMessage),
            headers: {
              'Content-Type': 'application/json',
              'Authorization':
                  "Bearer ${Get.find<GlobalController>().jwtToken}",
            },
            //TODO: change User id & name from global
            body: jsonEncode({
              "message": message.text,
              "name": globalController.user.name,
              "userId": globalController.user.userId,
              "role": role,
              "rideRequestId": rideRequestId
            }));
        if (response.statusCode == 200) {
          message.clear();
          debugPrint("Send Successfully.");
        } else {
          debugPrint("Failed");
        }
      } on Exception catch (e) {
        debugPrint(e.toString());
      }
    }
  }

  void getRideDetails(rideId) async {
    try {
      var response = await http.get(
          Uri.parse("${ApiConst.baseUrl}${ApiConst.getRideDetails}?id=$rideId"),
          headers: {"Authorization": "Bearer ${globalController.jwtToken}"});
      debugPrint(response.body);
      debugPrint(response.statusCode.toString());
      if (response.statusCode == 200) {
        rideDetails = NormalRideRequest.fromJson(json.decode(response.body));
        status(rideDetails.status);
        isDriverView = rideDetails.driverId == globalController.user.userId;

        role = isDriverView ? "driver" : "passenger";
        if (status.value == "ride_completed") {
          Get.offAllNamed(Routes.FINISHRIDE, arguments: rideDetails);
        }
        locationMessage();
        // locationUpdate();
        if (isDriverView) {
          Future.delayed(const Duration(seconds: 3), () {
            locationUpdate();
          });
        }

        isLoading(false);
      }
    } catch (e) {
      debugPrint("error getting ride: $e");
    }
  }

  String rideStatusMessage() {
    var name = isDriverView ? rideDetails.userName : rideDetails.driverName;
    var message = status.value == "ride_active"
        ? isDriverView
            ? "Ride has started"
            : "$name is on the way."
        : status.value == "arrived"
            ? isDriverView
                ? "Contact with passenger"
                : "$name arrived at \npickup location"
            : status.value == "ride_in_progress"
                ? "The ride Started"
                : status.value == "ride_canceled"
                    ? "Ride Canceled"
                    : status.value == "ride_completed"
                        ? "Ride Finished"
                        : "Ride Unknown";
    return message;
  }

  String buttonText() {
    switch (status.value) {
      case 'ride_active':
        return "I am at pickup location";
      case 'arrived':
        return "Ride begain";
      case 'ride_in_progress':
        return "Ride Finished";
      default:
        return "Unknown";
    }
  }

  void statusChange() async {
    String updatedStatus = "";
    String? otp; // Declare OTP variable

    if (status.value == "ride_active") {
      updatedStatus = "arrived";
    } else if (status.value == "arrived") {
      updatedStatus = "ride_in_progress";
    } else if (status.value == "ride_in_progress") {
      updatedStatus = "ride_completed";
    }
    debugPrint("updatedStatus $updatedStatus");
    // If the new status is ride_completed, show the OTP dialog
    if (updatedStatus == "ride_completed") {
      //TODO: added otp

      otp = await Get.defaultDialog<String>(
        title: "Enter OTP",
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Pinput(
              length: 4,
              onCompleted: (value) {
                Get.back(result: value);
              },
            )
           
          ],
        ),
      );

      if (otp == null || otp.isEmpty || otp.length < 4) {
        EasyLoading.showError("OTP is required to complete the ride");
        isLoading(false);
        return;
      }
    }

    try {
      isLoading(true);
      EasyLoading.show(status: "Updating status..");
      var response = await http.post(
        Uri.parse(ApiConst.baseUrl + ApiConst.rideUpdateStatus),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer ${Get.find<GlobalController>().jwtToken}",
        },
        body: jsonEncode({
          "rideRequestId": rideRequestId,
          "newStatus": updatedStatus, // Include OTP if available
          "otp": int.parse(otp ?? "0")
        }),
      );
      debugPrint(response.statusCode.toString());
      debugPrint(response.body);

      if (response.statusCode == 200) {
        status(updatedStatus);
        EasyLoading.dismiss();
        EasyLoading.showSuccess("Updated..",
            duration: const Duration(seconds: 2));
        if (updatedStatus == "ride_completed") {
          Get.offAllNamed(Routes.FINISHRIDE, arguments: rideDetails);
        }
        debugPrint("Update successfully.");
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError("Failed..");
        debugPrint("Failed");
      }
    } catch (e) {
      EasyLoading.showError("Failed..");
      debugPrint(e.toString());
    } finally {
      isLoading(false);
    }
  }

  @override
  void onClose() {
    locationUpdateTimer?.cancel();
    Get.delete<LocationController>();
    socketServiceController.socket.off('newMessage');
    socketServiceController.socket.off('locationUpdate');
    socketServiceController.socket.off('rideStatusUpdate');
    Get.delete<SocketServiceController>();
    super.onClose();
  }
}

class LastMessageModel {
  String role;
  String message;
  String name;
  LastMessageModel(
      {required this.role, required this.message, required this.name});

  factory LastMessageModel.fromJson(Map<String, dynamic> json) {
    return LastMessageModel(
        message: json["message"], role: json["role"], name: json["name"]);
  }
}
