import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:ridedriver/app/model/user_model.dart';
import 'package:ridedriver/app/routes/app_pages.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../const/api_const.dart';
import 'model/drivervehicles.dart';
import 'model/global_settings_model.dart';
import 'model/services_model.dart';

class GlobalController extends GetxController {
  late SharedPreferences prefs;
  final box = Hive.box("driver");
  // var isDriverMode = false.obs; // Observable variable
  RxList<DriverVehicle> myVehicles = <DriverVehicle>[].obs;
  Rx<DriverVehicle?> vehicle = Rx<DriverVehicle?>(null);
  RxList<Service> services = <Service>[].obs;
  late GlobalSettings settings;
  late UserModel user;
  //  = UserModel(
  //     userId: 2,
  //     name: "Md. Shihab Uddin",
  //     profilePicture:
  //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcyI9Cvp53aaP9XeRn-ZKbJDH2QaWC72O26A&s",
  //     userType: 'driver',
  //     isVerified: true,
  //     walletBalance: "100",
  //     gender: "Male",
  //     rating: 5,
  //     createdAt: DateTime.now(),
  //     updatedAt: DateTime.now(),
  //     phoneNumber: "01618938920");

  String jwtToken = "";
  // ="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoyLCJpYXQiOjE3MjQ0MjU1NjB9.RMr59lkWwxJH982JVpj9HVStznWufWtHNwHaRTqc2Aw";
  //"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoxLCJpYXQiOjE3MjExOTk2MTZ9.d18_FgOOYkO3vYotavXmdcID9Ty9LXIDB5tlNDSA5Ws";
  String fcmToken = "";

  var isLoading = true.obs; // Loading indicator
  var hasInternet = true.obs; // Internet connection status

  @override
  void onInit() async {
    super.onInit();
    prefs = await SharedPreferences.getInstance();
    _loadPreferences();
    await _initializeApp();
  }

  Future<void> _initializeApp() async {
    if (await _checkInternetConnection()) {
      hasInternet.value = true;
      // Internet available
      try {
        await fetchDataInParallel();
        isLoading.value = false; // Data loaded successfully
        log("isLoading value");
      } catch (e) {
        log("Error during initialization: $e");
        isLoading.value = false; // Stop loading even if there's an error
      }
    } else {
      // No internet
      hasInternet.value = false;
      isLoading.value = false;
    }
  }

  Future<bool> _checkInternetConnection() async {
    // final List<ConnectivityResult> connectivityResult =
    //     await (Connectivity().checkConnectivity());
    // return connectivityResult.contains(ConnectivityResult.mobile) ||
    //     connectivityResult.contains(ConnectivityResult.wifi);
    //TODO:: work on it

    return true;
  }

  Future<void> fetchDataInParallel() async {
    try {
      // Call services and settings API in parallel
      await Future.wait([
        getServices(),
        getGlobalSettings(),
      ]);
    } catch (e) {
      print("Error fetching data: $e");
    }
  }

  Future<void> getServices() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConst.baseUrl}/api/services'),
      );
      if (response.statusCode == 200) {
        List<dynamic> jsonData = jsonDecode(response.body);
        List<Service> servicesList =
            jsonData.map((service) => Service.fromJson(service)).toList();
        services.value = servicesList;
        print("======>${servicesList[0].vehicles![0].vehicleTypeId}");
      } else {
        print("Failed to fetch services. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching services: $e");
    }
  }

  Future<void> getGlobalSettings() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConst.baseUrl}/api/settings'),
      );
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonMap = jsonDecode(response.body)["settings"];
        settings = GlobalSettings.fromJson(jsonMap);
      } else {
        print("Failed to fetch settings. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching global settings: $e");
    }
  }

  Future<void> getWalletBalance() async {
    try {
      var response = await http.get(
        Uri.parse('${ApiConst.baseUrl}${ApiConst.walletBalance}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $jwtToken',
        },
      );
      if (response.statusCode == 200) {
        user.walletBalance = double.parse(
            json.decode(response.body)['wallet_balance'].toString());
        setUser(user); // Update user in SharedPreferences
      } else {
        throw Exception('Failed to fetch wallet balance');
      }
    } catch (e) {
      rethrow;
    }
  }

  // Load data from SharedPreferences
  void _loadPreferences() {
    // Load JWT token
    jwtToken = prefs.getString('jwtToken') ?? "";
    //  "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoyLCJpYXQiOjE3MjQ0MjU1NjB9.RMr59lkWwxJH982JVpj9HVStznWufWtHNwHaRTqc2Aw";

    // Load user data
    String? userData = prefs.getString('user');
    if (userData != null) {
      user = UserModel.fromJson(jsonDecode(userData));
      print("======>");
      print(user.gender);
      print(user.phoneNumber);
    }

    // Load vehicles
    String? vehiclesData = prefs.getString('myVehicles');
    if (vehiclesData != null) {
      List<dynamic> jsonData = jsonDecode(vehiclesData);

      myVehicles.value =
          jsonData.map((json) => DriverVehicle.fromJson(json)).toList();
    }

    update(); // Notify listeners that data has been updated
  }

  // Method to set and store user data
  Future<void> setUser(UserModel user) async {
    this.user = user;
    await prefs.setString('user', jsonEncode(user.toJson()));
    print("======>${user.gender}");
    update();
  }

  // Method to add a vehicle and store it
  void addToVehicle(DriverVehicle vehicle) async {
    myVehicles.add(vehicle);
    storeVehicles(myVehicles);
  }

  // Store the vehicle list in SharedPreferences
  void storeVehicles(List<DriverVehicle> vehicles) async {
    String jsonList =
        jsonEncode(vehicles.map((vehicle) => vehicle.toJson()).toList());

    await prefs.setString('myVehicles', jsonList);

    update();
  }

  // Method to set and store JWT token
  void setJwtToken(String token) {
    jwtToken = token;
    prefs.setString('jwtToken', token);
    update();
  }

  // Update wallet balance method
  void updateWalletBalance(double amount, {bool isAdding = true}) {
    double currentBalance = user.walletBalance!;
    if (isAdding) {
      currentBalance += amount;
    } else {
      currentBalance -= amount;
    }
    user.walletBalance = currentBalance;
    setUser(user); // Update user in SharedPreferences
  }

  // Check if sufficient funds are available for service charge/admin commission
  bool hasSufficientFunds(int requiredAmount) {
    return user.walletBalance! >= requiredAmount;
  }

  void logOut() {
    prefs.clear();
    Get.offAllNamed(Routes.SIGNUP);
  }

  Future<void> deleteAccount() async {
    try {
      print(user.userId);
      final response = await http.delete(
        Uri.parse('${ApiConst.baseUrl}/api/user/users/${user.userId}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $jwtToken',
        },
      );
      print("======> ${response.statusCode}");
      if (response.statusCode == 200) {
        prefs.clear();
        Get.offAllNamed(Routes.SIGNUP);
        box.delete("driver");
      } else {
        throw Exception('Failed to delete account');
      }
    } catch (e) {
      rethrow;
    }
  }
}
