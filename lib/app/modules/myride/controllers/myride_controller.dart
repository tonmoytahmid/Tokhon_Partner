import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ridedriver/app/global_controller.dart';
import 'package:ridedriver/const/api_const.dart';
import 'dart:convert';
import '../../../model/combinedride.dart';
import '../../../model/normal_ride_request_model.dart';

class MyrideController extends GetxController {
  var ongoingRides = <Ride>[].obs;
  var historyRides = <Ride>[].obs;
  GlobalController globalController = Get.find();
  var isLoading = false.obs;
  var currentTabIndex = 0.obs;

  var status = {
    "ride_completed": "Completed",
    "ride_cancelled": "Cancelled",
    "ride_active": "Active",
    "pending": "Pending",
    "bidding": "Bidding",
    "ride_in_progress": "In Progress",
    "arrived": "Arrived",
    "ride_placed": "Placed",
    "accepted": "Accepted",
    "deleted": "Deleted",
    "cancelled": "Cancelled",
  };

  @override
  void onInit() {
    super.onInit();
    fetchRideRequests('running');
  }

  Future<void> fetchRideRequests(String filter) async {
    try {
      isLoading.value = true;

      final queryPayload = _buildGraphQLQuery(filter);
      final response = await http.post(
        Uri.parse(ApiConst.baseUrl + ApiConst.graphqlUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${globalController.jwtToken}',
        },
        body: queryPayload,
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        if (jsonResponse['errors'] != null) {
          EasyLoading.showError('Failed to fetch ride requests');
          return;
        }

        List jsonList = jsonResponse['data']['getCombinedRides'];
        List<Ride> allRides =
            jsonList.map((json) => Ride.fromJson(json)).toList();

        allRides.sort((a, b) => b.time!.compareTo(a.time!));

        if (filter == 'running') {
          final currentDriverId = globalController.user.userId ?? -1;

          final acceptedRides = allRides.where((ride) {
            return ride.status == 'accepted' ||
                ride.status == 'ride_placed' ||
                ride.status == 'ride_active' ||
                ride.status == 'ride_in_progress' ||
                ride.status == 'arrived';
          }).toList();

          // Include all open bidding rides (fallback condition)
          final biddingRides = allRides.where((ride) {
            return ride.status == 'bidding' &&
                ride is NormalRideRequest &&
                (ride as NormalRideRequest).driverId == null;
          }).toList();

          final combinedRides = [...acceptedRides];

          for (var biddingRide in biddingRides) {
            if (!combinedRides.any((r) => r.id == biddingRide.id)) {
              combinedRides.add(biddingRide);
            }
          }

          ongoingRides.assignAll(combinedRides);
        } else if (filter == 'history') {
          historyRides.assignAll(allRides);
        }
      } else {
        EasyLoading.showError('Failed to fetch ride requests');
      }
    } catch (e) {
      EasyLoading.showError('Failed to fetch ride requests');
    } finally {
      isLoading.value = false;
      EasyLoading.dismiss();
    }
  }

  void onTabChanged(int index) {
    currentTabIndex.value = index;
    if (index == 0 && ongoingRides.isEmpty) {
      fetchRideRequests('running');
    } else if (index == 1 && historyRides.isEmpty) {
      fetchRideRequests('history');
    }
  }

  Future<void> onRefresh() async {
    if (currentTabIndex.value == 0) {
      await fetchRideRequests('running');
    } else {
      await fetchRideRequests('history');
    }
  }

  Future<void> updateRideRequestStatus(int requestId, String status) async {
    try {
      EasyLoading.show(status: 'Updating ride request status');
      final response = await http.patch(
        Uri.parse(ApiConst.baseUrl +
            ApiConst.updateRideSharingRequestStatus(requestId.toString())),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${globalController.jwtToken}',
        },
        body: json.encode({"status": status}),
      );
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        if (jsonResponse['errors'] != null) {
          EasyLoading.showError('Failed to update ride request status');
          return;
        }
        EasyLoading.showSuccess('Ride request status updated');
        Get.back();
        await onRefresh();
      } else {
        EasyLoading.showError('Failed to update ride request status');
      }
    } catch (e) {
      EasyLoading.showError('Failed to update ride request status');
    } finally {
      EasyLoading.dismiss();
    }
  }

  String _buildGraphQLQuery(String filter) {
    return json.encode({
      "query": """
      query {
        getCombinedRides(isDriver: true, filter:"$filter") {
          ... on NormalRide {
            id
            vehicle_type
            fare
            status
            pickup_point
            destination
            pickup_place
            destination_place
            time
            driver_id
            driver_name
            driver_pic
            driver_number
            driver_rating
            user_id
            user_name
            user_pic
            user_rating
            user_number
            passenger {
              name
              profile_picture
              rating
            }
            type
          }
          ... on ShareRide {
            ride_time
            available_seats
            total_seats
            pickup_point
            destination_point
            status
            RideSharingRequests {
              status
              id
              destination_point
              pickup_point
              requested_seats
              passenger {
                name
                profile_picture
                rating
              }
            }
            type
          }
        }
      }
      """
    });
  }
}

// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:ridedriver/app/global_controller.dart';
// import 'package:ridedriver/const/api_const.dart';
// import 'dart:convert';
// import '../../../model/combinedride.dart';

// class MyrideController extends GetxController {
//   // Lists to store ongoing and history ride requests
//   var ongoingRides = <Ride>[].obs;
//   var historyRides = <Ride>[].obs;
//   GlobalController globalController = Get.find();
//   var isLoading = false.obs;
//   // Current tab index
//   var currentTabIndex = 0.obs;
//   //status         type: DataTypes.ENUM('pending', 'ride_placed', 'ride_active', 'arrived', 'ride_in_progress', 'ride_canceled', 'ride_completed', 'deleted'),
//   var status = {
//     "ride_completed": "Completed",
//     "ride_cancelled": "Cancelled",
//     "ride_active": "Active",
//     "pending": "Pending",
//     "bidding": "Bidding",
//     "ride_in_progress": "In Progress",
//     "arrived": "Arrived",
//     "ride_placed": "Placed",
//     "accepted": "Accepted",
//     "deleted": "Deleted",
//     "cancelled": "Cancelled",
//   };

//   @override
//   void onInit() {
//     super.onInit();
//     fetchRideRequests('running'); // Fetch ongoing rides on init
//   }

//   // Method to fetch ride requests based on the filter
//   Future<void> fetchRideRequests(String filter) async {
//     try {
//       isLoading.value = true;

//       // Building the GraphQL query
//       final queryPayload = _buildGraphQLQuery(filter);

//       // Making the GraphQL request
//       final response = await http.post(
//         Uri.parse(ApiConst.baseUrl + ApiConst.graphqlUrl),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': 'Bearer ${Get.find<GlobalController>().jwtToken}',
//         },
//         body: queryPayload,
//       );

//       if (response.statusCode == 200) {
//         var jsonResponse = jsonDecode(response.body);
//         if (jsonResponse['errors'] != null) {
//           EasyLoading.showError('Failed to fetch ride requests');
//           return;
//         }

//         List<Ride> test = [];
//         List jsonList = jsonResponse['data']['getCombinedRides'];

//         test = jsonList.map((json) => Ride.fromJson(json)).toList();
//         test.sort((a, b) => b.time!.compareTo(a.time!));
//         if (filter == 'running') {
//           ongoingRides.assignAll(test);
//         } else if (filter == 'history') {
//           historyRides.assignAll(test);
//         }
//       } else {
//         EasyLoading.showError('Failed to fetch ride requests');
//       }
//     } catch (e) {
//       EasyLoading.showError('Failed to fetch ride requests');
//     } finally {
//       isLoading.value = false;
//       EasyLoading.dismiss();
//     }
//   }

//   // Method to handle tab change
//   void onTabChanged(int index) {
//     currentTabIndex.value = index;
//     if (index == 0 && ongoingRides.isEmpty) {
//       fetchRideRequests('running');
//     } else if (index == 1 && historyRides.isEmpty) {
//       fetchRideRequests('history');
//     }
//   }

//   // Method to handle swipe to refresh
//   Future<void> onRefresh() async {
//     if (currentTabIndex.value == 0) {
//       await fetchRideRequests('running');
//     } else {
//       await fetchRideRequests('history');
//     }
//   }

// // method to accept or reject ride request (change status)
//   Future<void> updateRideRequestStatus(int requestId, String status) async {
//     try {
//       EasyLoading.show(status: 'Updating ride request status');
//       final response = await http.patch(
//         Uri.parse(ApiConst.baseUrl +
//             ApiConst.updateRideSharingRequestStatus(requestId.toString())),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': 'Bearer ${Get.find<GlobalController>().jwtToken}',
//         },
//         body: json.encode({"status": status}),
//       );
//       if (response.statusCode == 200) {
//         var jsonResponse = jsonDecode(response.body);
//         if (jsonResponse['errors'] != null) {
//           EasyLoading.showError('Failed to update ride request status');
//           return;
//         }
//         EasyLoading.showSuccess('Ride request status updated');
//         Get.back();
//         await onRefresh();
//       } else {
//         EasyLoading.showError('Failed to update ride request status');
//       }
//     } catch (e) {
//       EasyLoading.showError('Failed to update ride request status');
//     } finally {
//       EasyLoading.dismiss();
//     }
//   }

//   String _buildGraphQLQuery(String filter) {
//     // GraphQL query for driver
//     return json.encode({
//       "query": """
//     query {
//   getCombinedRides(isDriver: true, filter:"$filter") {
//     ... on NormalRide {
//       id
//       vehicle_type
//       fare
//       status
//       pickup_point
//       destination
//       pickup_place
//       destination_place
//       time
//       driver_id
//       driver_name
//       driver_pic
//       driver_number
//       driver_rating
//       user_id
//       user_name
//       user_pic
//       user_rating
//       user_number
//       passenger {
//         name
//         profile_picture
//         rating
//       }
//       type
//     }
//     ... on ShareRide{
//       ride_time
//       available_seats
//       total_seats
//       pickup_point
//       destination_point
//       status
//       RideSharingRequests {
//         status
//         id
//         destination_point
//         pickup_point
//         requested_seats
//         passenger {
//           name
//           profile_picture
//           rating
//         }
//       }
//       type
//     }
//   }
// }
//   """
//     });
//   }

//   // String _buildGraphQLQuery(String filter) {
//   //   return json.encode({
//   //     "query": """
//   //   query {
//   //     getCombinedRides(isDriver: true, filter: "$filter") {
//   //       ... on NormalRide {
//   //         id
//   //         vehicle_type
//   //         fare
//   //         status
//   //         pickup_point
//   //         destination
//   //         pickup_place
//   //         destination_place
//   //         time
//   //         driver_id
//   //         driver_name
//   //         driver_pic
//   //         driver_number
//   //         driver_rating
//   //         user_id
//   //         user_name
//   //         user_pic
//   //         user_rating
//   //         user_number
//   //         passenger {
//   //           name
//   //           profile_picture
//   //           rating
//   //         }
//   //         type
//   //       }
//   //     }
//   //   }
//   //   """
//   //   });
//   // }
// }
