import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ridedriver/app/model/drivervehicles.dart';
import 'package:ridedriver/app/model/normal_ride_request_model.dart';
import 'package:ridedriver/app/model/services_model.dart';
import 'package:ridedriver/app/modules/myvehicle/controllers/myvehicle_controller.dart';
import 'package:ridedriver/app/widgets/offer_price/offer_price_controller.dart';
import 'package:http/http.dart' as http;
import 'package:ridedriver/app/widgets/primary_btn.dart';
import 'package:ridedriver/app/widgets/secondary.dart';
import 'package:ridedriver/const/const.dart';
import '../../../../const/api_const.dart';
import '../../../Theme/colors.dart';
import '../../../model/location_model.dart';
import '../../../services/location_service.dart';
import '../../../services/socket_service.dart';
import '../../../global_controller.dart';
import '../../../routes/app_pages.dart';

class DriverHomeController extends GetxController
    implements OfferPriceController {
  @override
  TextEditingController priceController = TextEditingController();
  final LocationController _locationController = LocationController();
  GlobalController globalController = Get.find<GlobalController>();
  MyvehicleController myvehicleController = Get.put(MyvehicleController());
  final box = Hive.box("driver");
  @override
  var offerPrice = 0.0.obs;
  var isBottomLoading = true.obs;
  var rideDetailsVisible = true.obs;
  var loadingStatus = "finding_ride_request".obs;
  RxList<NormalRideRequest> rideRequests = <NormalRideRequest>[].obs;
  late NormalRideRequest currentRide;
  Rx<Service?> selectedService = Rx(null);
  Rx<DriverVehicle?> selectedVehicle = Rx(null);
  var isServicesLoading = false.obs;
  RxList<Service> services = <Service>[].obs;
  RxList<Service> filteredServices = <Service>[].obs;
  RxList<TextEditingController> priceControllers =
      <TextEditingController>[].obs;
  RxString mylocation =
      "23.8184798,90.4161281".obs; // Example coordinates for 'mylocation'
  RxString anotherlocation =
      "23.8119308,90.4165081".obs; // Example coordinates for 'anotherlocation'
  RxString destination =
      "23.7945087,90.4224647".obs; // Example coordinates for 'destination'
  var isOnline = false.obs;
  final SocketServiceController socketServiceController =
      Get.put(SocketServiceController());
  Timer? locationUpdateTimer;

  var selectedCategory = 0.obs;
  var selectedSearchDate = Rxn<DateTime>(); // nullable observable

  @override
  void onInit() {
    super.onInit();
    loadData();
    getServices();
    getBanglaAddress(23.7820, 90.4231);
    myvehicleController.fetchVehicles();
  }

  void clearRideRequests() {
    rideRequests.clear();
    isBottomLoading.value = true;
    loadingStatus.value = "finding_ride_request";
  }

  void loadData() {
    if (box.get(HiveConst.selectedService) != null) {
      var serviceData = box.get(HiveConst.selectedService);
      Map<String, dynamic> service = jsonDecode(jsonEncode(serviceData));
      selectedService.value = Service.fromJson(service);
    }
    if (box.get(HiveConst.selectedVehicle) != null) {
      var vehicleData = box.get(HiveConst.selectedVehicle);
      Map<String, dynamic> vehicle = jsonDecode(jsonEncode(vehicleData));
      selectedVehicle.value = DriverVehicle.fromJson(vehicle);
    }
    if (box.get(HiveConst.isOnline) != null) {
      isOnline.value = box.get(HiveConst.isOnline);
    }
    if (box.get(HiveConst.selectedService) != null &&
        box.get(HiveConst.selectedVehicle) != null &&
        box.get(HiveConst.isOnline) != null) {
      locationUpdate();
    }
    // locationUpdate();
  }

  void locationUpdate() async {
    debugPrint("Getting location");
    LocationModel? location = await _locationController.getLocation();
    debugPrint("Live Location: ${location!.latitude} ${location.longitude}");
    updateLocation(
        globalController.user.userId!,
        location.latitude,
        location.longitude,
        selectedService.value!.id,
        selectedVehicle.value!.vehicleTypeId);

    //for finding all rides
    getNearbyRideRequest(location.latitude, location.longitude,
        selectedService.value!.id, selectedVehicle.value!.vehicleTypeId);
    debugPrint(
        "Getting nearby rides for ${location.latitude} ${location.longitude} ${selectedService.value!.id} ${selectedVehicle.value!.vehicleTypeId}");

    listenForRideRequests();
  }

  void toggleStatus() {
    if (!isOnline.value) {
      // Get verified vehicles
      List<DriverVehicle> verifiedVehicles = myvehicleController.vehicles
          .where((vehicle) => vehicle.status == "verified")
          .toList();

      if (verifiedVehicles.length == 1) {
        final onlyVehicle = verifiedVehicles.first;
        selectedVehicle.value = onlyVehicle;

        // Filter eligible services
        var eligibleServices = services.where((service) {
          return service.vehicles?.any(
                (v) => v.vehicleTypeId == onlyVehicle.vehicleTypeId,
              ) ??
              false;
        }).toList();

        filteredServices.value = eligibleServices;

        if (eligibleServices.isEmpty) {
          Get.snackbar("Error", "No services available for this vehicle".tr);
          return;
        }

        if (eligibleServices.length == 1) {
          selectedService.value = eligibleServices.first;

          // Store to Hive
          box.put(HiveConst.selectedService, selectedService.value!.toJson());
          box.put(HiveConst.selectedVehicle, selectedVehicle.value!.toJson());
          box.put(HiveConst.isOnline, true);

          debugPrint(
              "Auto Go Online with ${selectedService.value!.name} & ${onlyVehicle.vehicleTypeName}");

          if (selectedService.value!.type == "share-ride") {
            Get.toNamed(Routes.SEARCH, arguments: {
              "service": selectedService.value,
              "driverVehicle": selectedVehicle.value,
            });
          } else {
            isOnline.value = true;
            locationUpdate();
          }
          return;
        }
      }

      // Show bottom sheet for manual selection
      Get.bottomSheet(
        Container(
          padding: const EdgeInsets.all(16),
          height: 310,
          decoration: const BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Go Online".tr,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Text("Select a vehicle and service to go online".tr,
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),

                // Vehicle Selection
                Obx(() {
                  RxList<DriverVehicle> myVehicles = myvehicleController
                      .vehicles
                      .where((vehicle) => vehicle.status == "verified")
                      .toList()
                      .obs;

                  if (myVehicles.isEmpty) {
                    return SecondaryBtn(
                      text: "Add Vehicle",
                      isActive: true,
                      onPress: () {
                        Get.back();
                        Get.toNamed(Routes.MYVEHICLE);
                      },
                      isLoading: false,
                      height: 54,
                      width: Get.width,
                    );
                  } else {
                    return Container(
                      padding: const EdgeInsets.all(10),
                      height: 50,
                      decoration: BoxDecoration(
                        color: lightGreyColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: DropdownButton<DriverVehicle>(
                        borderRadius: BorderRadius.circular(10),
                        underline: const SizedBox(),
                        isExpanded: true,
                        elevation: 0,
                        value: selectedVehicle.value,
                        hint: Text(
                          "Select Vehicle".tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 16,
                          ),
                        ),
                        items: myVehicles.map((DriverVehicle vehicle) {
                          return DropdownMenuItem<DriverVehicle>(
                            value: vehicle,
                            child: Text(
                                "${vehicle.vehicleTypeName}-${vehicle.vehicleDetails.number}"),
                          );
                        }).toList(),
                        onChanged: (newVehicle) {
                          selectedVehicle.value = newVehicle;
                          log("Selected vehicle: ${newVehicle?.vehicleTypeName}  ${newVehicle?.vehicleTypeId}");

                          var eligibleServices = services.where((service) {
                            return service.vehicles?.any((v) =>
                                    v.vehicleTypeId ==
                                    newVehicle?.vehicleTypeId) ??
                                false;
                          }).toList();

                          log("Eligible services: ${eligibleServices.length}");

                          if (eligibleServices.length == 1) {
                            selectedService.value = eligibleServices.first;
                            filteredServices.value = eligibleServices;
                          } else {
                            selectedService.value = null;
                            filteredServices.value = eligibleServices;
                          }
                        },
                      ),
                    );
                  }
                }),

                const SizedBox(height: 16),

                // Service Selection
                Obx(() {
                  if (selectedVehicle.value == null) {
                    return Container();
                  }

                  List<Service> availableServices =
                      filteredServices.isNotEmpty ? filteredServices : services;

                  if (availableServices.isEmpty) {
                    return Text("No services available for this vehicle.".tr);
                  } else {
                    return Container(
                      padding: const EdgeInsets.all(10),
                      height: 50,
                      decoration: BoxDecoration(
                        color: lightGreyColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: DropdownButton<Service>(
                        borderRadius: BorderRadius.circular(10),
                        underline: const SizedBox(),
                        isExpanded: true,
                        elevation: 0,
                        value: selectedService.value,
                        hint: Text(
                          "Which Service You want to Provide".tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 16,
                          ),
                        ),
                        items: availableServices
                            .map<DropdownMenuItem<Service>>((Service service) {
                          return DropdownMenuItem<Service>(
                            value: service,
                            child: Text(service.name),
                          );
                        }).toList(),
                        onChanged: (Service? newService) {
                          selectedService.value = newService;
                        },
                      ),
                    );
                  }
                }),

                const SizedBox(height: 16),

                // Go Online Button
                Obx(() => PrimaryBtn(
                      text: selectedService.value != null
                          ? selectedService.value!.type == "share-ride"
                              ? "Add Ride".tr
                              : "Go Online".tr
                          : selectedVehicle.value != null
                              ? "Select Service".tr
                              : "Select Vehicle".tr,
                      isActive: selectedService.value != null &&
                          selectedVehicle.value != null,
                      onPress: () {
                        Get.back();
                        debugPrint(
                            "Go Online service = ${selectedService.value!.name} & vehicle = ${selectedVehicle.value!.vehicleTypeName}");

                        box.put(HiveConst.selectedService,
                            selectedService.value!.toJson());
                        box.put(HiveConst.selectedVehicle,
                            selectedVehicle.value!.toJson());
                        box.put(HiveConst.isOnline, true);

                        if (selectedService.value!.type == "share-ride") {
                          Get.toNamed(Routes.SEARCH, arguments: {
                            "service": selectedService.value,
                            "driverVehicle": selectedVehicle.value,
                          });
                        } else {
                          isOnline.value = true;
                          locationUpdate();
                        }
                      },
                      isLoading: false,
                      height: 54,
                      width: Get.width,
                    )),
              ],
            ),
          ),
        ),
      );
    } else {
      // Go Offline
      isOnline.value = false;
      clearRideRequests();
      selectedVehicle.value = null;
      selectedService.value = null;
      box.put(HiveConst.isOnline, null);
      box.put(HiveConst.selectedService, null);
      box.put(HiveConst.selectedVehicle, null);
    }
  }

  // void toggleStatus() {
  //   if (!isOnline.value) {
  //     Get.bottomSheet(Container(
  //       padding: const EdgeInsets.all(16),
  //       height: 310,
  //       decoration: const BoxDecoration(
  //         color: whiteColor,
  //         borderRadius: BorderRadius.only(
  //           topLeft: Radius.circular(20),
  //           topRight: Radius.circular(20),
  //         ),
  //       ),
  //       child: SingleChildScrollView(
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text("Go Online".tr,
  //                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
  //             const SizedBox(height: 16),
  //             Text("Select a vehicle and service to go online".tr,
  //                 style: TextStyle(fontSize: 16)),
  //             const SizedBox(height: 16),
  //             // Vehicle Selection
  //             Obx(() {
  //               RxList<DriverVehicle> myVehicles = myvehicleController.vehicles
  //                   .where((vehicle) {
  //                     return vehicle.status == "verified";
  //                   })
  //                   .toList()
  //                   .obs;
  //               if (myVehicles.isEmpty) {
  //                 return SecondaryBtn(
  //                   text: "Add Vehicle",
  //                   isActive: true,
  //                   onPress: () {
  //                     Get.back();
  //                     Get.toNamed(Routes.MYVEHICLE);
  //                   },
  //                   isLoading: false,
  //                   height: 54,
  //                   width: Get.width,
  //                 );
  //               } else {
  //                 return Container(
  //                   padding: const EdgeInsets.all(10),
  //                   height: 50,
  //                   decoration: BoxDecoration(
  //                       color: lightGreyColor,
  //                       borderRadius: BorderRadius.circular(10)),
  //                   child: DropdownButton<DriverVehicle>(
  //                     borderRadius: BorderRadius.circular(10),
  //                     underline: const SizedBox(),
  //                     isExpanded: true,
  //                     elevation: 0,
  //                     value: selectedVehicle.value,
  //                     hint: Text(
  //                       "Select Vehicle".tr,
  //                       style: TextStyle(
  //                         fontWeight: FontWeight.normal,
  //                         fontSize: 16,
  //                       ),
  //                     ),
  //                     items: myVehicles.map((DriverVehicle vehicle) {
  //                       return DropdownMenuItem<DriverVehicle>(
  //                         value: vehicle,
  //                         child: Text(
  //                             "${vehicle.vehicleTypeName}-${vehicle.vehicleDetails.number}"),
  //                       );
  //                     }).toList(),
  //                     onChanged: (newVehicle) {
  //                       selectedVehicle.value = newVehicle;
  //                       log("Selected vehicle: ${newVehicle?.vehicleTypeName}  ${newVehicle?.vehicleTypeId}");
  //                       // Filter services based on selected vehicle
  //                       var eligibleServices = services.where((service) {
  //                         return service.vehicles?.any((v) =>
  //                                 v.vehicleTypeId ==
  //                                 newVehicle?.vehicleTypeId) ??
  //                             false;
  //                       }).toList();

  //                       log("Eligible services: ${eligibleServices.length}");

  //                       if (eligibleServices.length == 1) {
  //                         selectedService.value = eligibleServices.first;
  //                         filteredServices.value = eligibleServices;
  //                       } else {
  //                         selectedService.value = null;
  //                         filteredServices.value = eligibleServices;
  //                       }
  //                     },
  //                   ),
  //                 );
  //               }
  //             }),
  //             const SizedBox(height: 16),
  //             // Service Selection
  //             Obx(() {
  //               if (selectedVehicle.value == null) {
  //                 return Container();
  //               }

  //               List<Service> availableServices =
  //                   filteredServices.isNotEmpty ? filteredServices : services;

  //               if (availableServices.isEmpty) {
  //                 return Text("No services available for this vehicle.".tr);
  //               } else {
  //                 // If services are available, display a dropdown for selecting a service
  //                 return Container(
  //                   padding: const EdgeInsets.all(10),
  //                   height: 50,
  //                   decoration: BoxDecoration(
  //                     color: lightGreyColor,
  //                     borderRadius: BorderRadius.circular(10),
  //                   ),
  //                   child: DropdownButton<Service>(
  //                     borderRadius: BorderRadius.circular(10),
  //                     underline: const SizedBox(),
  //                     isExpanded: true,
  //                     elevation: 0,
  //                     value: selectedService.value,
  //                     hint: Text(
  //                       "Which Service You want to Provide".tr,
  //                       style: TextStyle(
  //                         fontWeight: FontWeight.normal,
  //                         fontSize: 16,
  //                       ),
  //                     ),
  //                     items: availableServices
  //                         .map<DropdownMenuItem<Service>>((Service service) {
  //                       return DropdownMenuItem<Service>(
  //                         value: service,
  //                         child: Text(service.name),
  //                       );
  //                     }).toList(), // Ensure this is of type List<DropdownMenuItem<Service>>
  //                     onChanged: (Service? newService) {
  //                       selectedService.value = newService;
  //                     },
  //                   ),
  //                 );
  //               }
  //             }),

  //             const SizedBox(height: 16),

  //             // Go Online Button
  //             Obx(() => PrimaryBtn(
  //                   text: selectedService.value != null
  //                       ? selectedService.value!.type == "share-ride"
  //                           ? "Add Ride".tr
  //                           : "Go Online".tr
  //                       : selectedVehicle.value != null
  //                           ? "Select Service".tr
  //                           : "Select Vehicle".tr,
  //                   isActive: selectedService.value != null &&
  //                       selectedVehicle.value != null,
  //                   onPress: () {
  //                     Get.back();
  //                     debugPrint(
  //                         "Go Online service = ${selectedService.value!.name} & vehicle = ${selectedVehicle.value!.vehicleTypeName}");

  //                     //store data in hive
  //                     box.put(HiveConst.selectedService,
  //                         selectedService.value!.toJson());
  //                     box.put(HiveConst.selectedVehicle,
  //                         selectedVehicle.value!.toJson());
  //                     box.put(HiveConst.isOnline, true);

  //                     if (selectedService.value!.type == "share-ride") {
  //                       Get.toNamed(Routes.SEARCH, arguments: {
  //                         "service": selectedService.value,
  //                         "driverVehicle": selectedVehicle.value,
  //                       });
  //                     } else {
  //                       isOnline.value = !isOnline.value;
  //                       locationUpdate();
  //                     }
  //                   },
  //                   isLoading: false,
  //                   height: 54,
  //                   width: Get.width,
  //                 )),
  //           ],
  //         ),
  //       ),
  //     ));
  //   } else {
  //     isOnline.value = false;
  //     clearRideRequests();
  //     selectedVehicle.value = null;
  //     selectedService.value = null;
  //     box.put(HiveConst.isOnline, null);
  //     box.put(HiveConst.selectedService, null);
  //     box.put(HiveConst.selectedVehicle, null);
  //   }
  // }

  void onSkip() {
    isBottomLoading(true);
    loadingStatus.value = "finding_ride_request";
    rideRequests.removeAt(0);
    if (rideRequests.isNotEmpty) {
      isBottomLoading(false);
      offerPrice.value = rideRequests[0].fare ?? 0;
    }
  }

  void onBid(int index) async {
    try {
      final GlobalController globalController = Get.find<GlobalController>();
      // adminComission from service Vehicle
      String? fcmToken = await FirebaseMessaging.instance.getToken();
      double totalFare = double.tryParse(priceControllers[index].text) ?? 0;
      double adminCommissionNeed =
          (globalController.settings.commission! / 100) * totalFare;

      //Ensure driver has enough balance for admin commission
      if (!globalController.hasSufficientFunds(adminCommissionNeed.toInt())) {
        Get.defaultDialog(
          title: '',
          content: Stack(
            children: [
              Positioned(
                  top: -5,
                  right: 1,
                  child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(Icons.close))),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/icon/sadwallet.png",
                      height: 50, width: 50),
                  const SizedBox(height: 16),
                  Text(
                    'Insufficient Balance'.tr,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "pay_admin_charge".trParams(
                        {'amount': adminCommissionNeed.toStringAsFixed(0)}),
                    // 'You have to pay admin Charge $adminCommissionNeed\$ in advance from your wallet.'.tr,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  PrimaryBtn(
                      text: "Topup Now".tr,
                      isActive: true,
                      onPress: () {
                        Get.toNamed(Routes.ADDTOWALLET,
                            arguments: Routes.BID_RESPONSE);
                      },
                      isLoading: false,
                      height: 54,
                      width: Get.width)
                ],
              ),
            ],
          ),
          radius: 10.0,
        );
        return;
      }

      isBottomLoading(true);
      loadingStatus.value = "adding bid..";
      Map<String, dynamic> bidData = {
        "rideRequestId": rideRequests[index].id,
        "riderId": globalController.user.userId,
        "bidAmount": double.parse(priceControllers[index].text),
        "profilePic": globalController.user.profilePicture,
        "rating": globalController.user.rating,
        "name": globalController.user.name,
        "vehicle":
            "${selectedVehicle.value!.vehicleTypeName} ${selectedVehicle.value!.vehicleDetails.number}",
        "vehicleNumber": selectedVehicle.value!.vehicleDetails.number,
        "number": globalController.user.phoneNumber,
        "fcmToken": globalController.fcmToken,
        "adminCommissionRate": globalController.settings.commission,
        "serviceCharge": globalController.settings.serviceCharge,
      };

      // Pretty-print JSON
      debugPrint("Bid Data: ${JsonEncoder.withIndent('  ').convert(bidData)}");

      var response =
          await http.post(Uri.parse(ApiConst.baseUrl + ApiConst.bidOnRide),
              headers: {
                'Content-Type': 'application/json',
                'Authorization':
                    "Bearer ${Get.find<GlobalController>().jwtToken}",
              },
              body: jsonEncode({
                //  "status": "running",
                "fcmToken": fcmToken,
                "rideRequestId": rideRequests[index].id,
                "riderId": globalController.user.userId,
                "bidAmount": double.parse(priceControllers[index].text),
                "profilePic":
                    globalController.user.profilePicture ?? AppConst.profilePic,
                "rating": globalController.user.rating,
                "name": globalController.user.name,
                "vehicle":
                    "${selectedVehicle.value!.vehicleTypeName} ${selectedVehicle.value!.vehicleDetails.number}",
                "vehicleNumber": selectedVehicle.value!.vehicleDetails.number,
                "number": globalController.user.phoneNumber,

                "adminCommissionRate": globalController.settings.commission,
                "serviceCharge": globalController.settings.serviceCharge,
              }));

      if (response.statusCode == 200) {
        loadingStatus.value = "Added bid. waiting for response".tr;
        listenUpdate(rideRequests[index].id!);

        //       await Future.delayed( Duration(seconds: 2)); // short pause
      } else if (response.statusCode == 500) {
        var jsonbody = jsonDecode(response.body);
        Get.snackbar(jsonbody["message"], jsonbody["error"]);
        onSkip();
      }
    } catch (e) {
      Get.snackbar("Failed", "Failed to add bid");
      onSkip();
    }
  }

  void listenUpdate(int rideRequestId) {
    // Join the ride request channel
    socketServiceController.socket.emit('joinRideRequest', rideRequestId);
    debugPrint("Listening ride request id: $rideRequestId");
    socketServiceController.socket.on('rideStatusUpdate', (data) {
      debugPrint("data from update: $data");
      try {
        if (data["rideRequestId"] == rideRequestId) {
          if (data["status"] == "accepted" &&
              data["riderId"] == globalController.user.userId) {
            //accepted bid
            loadingStatus("bid accepted. waiting for payment..".tr);
          } else if (data["status"] == "canceled" &&
              data["riderId"] == globalController.user.userId) {
            //bid canceled

            loadingStatus("Bid canceled..Finding ride..");
            Future.delayed(const Duration(seconds: 3), () {
              onSkip();
            });
          } else if (data["status"] == "canceled") {
            loadingStatus("Ride Canceled..Finding ride..");
            Future.delayed(const Duration(seconds: 3), () {
              onSkip();
            });
          } else if (data["status"] == "ride_active" &&
              data["riderId"] == globalController.user.userId) {
            if (data["paymentMethod"] == 'cash') {
              loadingStatus("Passenger will pay in cash".tr);
            } else {
              loadingStatus('passenger_paid_by'
                  .trParams({'method': data['paymentMethod']}));
              // loadingStatus("Passenger paid by ${data["paymentMethod"]}");
            }

            Future.delayed(const Duration(seconds: 3), () {
              Get.offAllNamed(Routes.VIEWRIDE, arguments: rideRequestId);
            });
          } else {
            loadingStatus("Another Bid Accepted..");
            Future.delayed(const Duration(seconds: 3), () {
              onSkip();
            });
          }
        }
        debugPrint('New rideBidUpdate: $data');
      } catch (e) {
        debugPrint('Error rideRequest: $e');
      }
    });
  }

  // Update driver's location
  void updateLocation(int driverId, double latitude, double longitude,
      String serviceId, String vehicleType) {
    debugPrint('Updating location');
    socketServiceController.socket.emit('driverUpdateLocation', {
      'driverId': driverId,
      'latitude': latitude,
      'longitude': longitude,
      'serviceId': serviceId,
      'vehicleType': vehicleType,
    });
  }

  void listenForRideRequests() {
    socketServiceController.socket.on('rideRequest', (data) {
      try {
        debugPrint('New ride request: $data');
        NormalRideRequest ride = NormalRideRequest.fromJson(data);
        rideRequests.add(ride);
        priceControllers
            .add(TextEditingController(text: ride.fare?.toString() ?? ''));
        log("dateTime rquired? ${rideRequests[0].extraDetails!["dateTimeRequired"]}");
        if (loadingStatus.value.contains('Finding')) {
          isBottomLoading(false);
          offerPrice.value = rideRequests[0].fare ?? 0;
        }
      } catch (e) {
        debugPrint("Error ride: $e");
      }
      // Handle the ride request data here, e.g., notify the driver, show a dialog, etc.
    });
  }

  void getNearbyRideRequest(
      double lat, double lng, String serviceId, String vehicleTypeId) async {
    debugPrint("Getting nearby rides");

    try {
      // Construct URL with query parameters
      var url =
          Uri.parse("${ApiConst.baseUrl}${ApiConst.nearbyRideRequest}").replace(
        queryParameters: {
          "latitude": lat.toString(),
          "longitude": lng.toString(),
          "serviceId": serviceId,
          "vehicleType": vehicleTypeId
        },
      );

      // API Request
      var response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer ${Get.find<GlobalController>().jwtToken}",
        },
      );

      if (response.statusCode == 200) {
        try {
          var decodedData = jsonDecode(response.body);

          // Ensure response is a list
          if (decodedData is! List) {
            throw Exception(
                "Unexpected response format: Expected List but got ${decodedData.runtimeType}");
          }

          List<NormalRideRequest> rideList = decodedData.map((ride) {
            return NormalRideRequest.fromJson(ride as Map<String, dynamic>);
          }).toList();
          for (var ride in rideList) {
            priceControllers
                .add(TextEditingController(text: ride.fare?.toString() ?? ''));
          }
          rideRequests.clear();
          rideRequests.addAll(rideList);
          log("Total Rides Found: ${rideRequests.length}");

          if (rideRequests.isNotEmpty) {
            log("First Ride Extra Details: ${rideRequests[0].extraDetails?["dateTimeRequired"]}");

            if (loadingStatus.value.contains('finding') ||
                loadingStatus.value.contains('Finding')) {
              isBottomLoading(false);
              offerPrice.value = rideRequests[0].fare ?? 0;
            }
          }
        } catch (jsonError) {
          log("JSON Parsing Error: $jsonError");
          Get.snackbar("Error", "Invalid response format. Please try again.");
        }
      } else {
        Get.snackbar(
            "Error", "Failed to fetch rides. Status: ${response.statusCode}");
      }
    } catch (e) {
      log("Error: $e");
      Get.snackbar("Failed to retrieve request", "Error: $e. Try again.");
    }
  }

  // void getNearbyRideRequest(
  //     double lat, double lng, String serviceId, String vehicleTypeId) async {
  //   debugPrint("Getting nearby rides");
  //   var parameterValue = {
  //     "latitude": lat,
  //     "longitude": lng,
  //     "serviceId": serviceId,
  //     "vehicleType": vehicleTypeId
  //   };
  //   var url = "${ApiConst.baseUrl}${ApiConst.nearbyRideRequest}?";
  //   parameterValue.forEach((key, value) {
  //     url = "$url$key=$value";
  //     if (key != "vehicleType") {
  //       url = "$url&";
  //     }
  //   });

  //   try {
  //     var response = await http.get(
  //       Uri.parse(url),
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': "Bearer ${Get.find<GlobalController>().jwtToken}",
  //       },
  //     );
  //     debugPrint(response.body);
  //     if (response.statusCode == 200) {
  //       debugPrint(response.body);
  //       print("111111");
  //       List jsonList = jsonDecode(response.body);
  //       print("222222");

  //       // List<NormalRideRequest> rideList =
  //       //     jsonList.map((ride) => NormalRideRequest.fromJson(ride)).toList();
  //       print("333333");
  //       rideRequests.addAll(rideList);
  //       log("dateTime rquired? ${rideRequests[0].extraDetails!["dateTimeRequired"]}");
  //       if (loadingStatus.value.contains('Finding') &&
  //           rideRequests.isNotEmpty) {
  //         print("444444");
  //         isBottomLoading(false);
  //         offerPrice.value = rideRequests[0].fare ?? 0;
  //       }
  //     }
  //   } catch (e) {
  //     print(e.toString());
  //     Get.snackbar("Failed to retrive request", "$e. Try again");
  //   }
  // }

  void onPriceChanged(int index, String value) {
    priceControllers[index].text = value;
    update();
  }

  void getServices() {
    isServicesLoading(true);

    services.value = globalController.services;
    isServicesLoading(false);
  }

  Future<String?> getBanglaAddress(double lat, double lng) async {
    const String apiKey =
        'bkoi_d8fcc8182236991aab7c9b7ad43d8696f8fc2c0069fa05d395f0c732710498b2';
    final String url =
        'https://barikoi.xyz/v2/api/search/reverse/geocode?api_key=$apiKey&longitude=$lng&latitude=$lat&country=true&district=true&post_code=true&sub_district=true&union=true&pauroshova=true&location_type=true&division=true&address=true&area=true&bangla=true&thana=true';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return data['place']['address_bn']; // This will be in Bangla
    } else {
      return null;
    }
  }

  @override
  void onClose() {
    for (var controller in priceControllers) {
      controller.dispose();
    }
    super.onClose();
  }
}
