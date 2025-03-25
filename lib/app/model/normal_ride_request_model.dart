// ignore_for_file: overridden_fields

import 'dart:convert';

import 'package:ridedriver/app/model/user_model.dart';

import 'combinedride.dart';

class NormalRideRequest extends Ride {
  int? userId;
  String? serviceId;
  @override
  String? vehicleType;
  Map<String, double> pickupPoint;
  Map<String, double> destination;
  String pickupPlace;
  String destinationPlace;
  String? userName;
  String? userPic;
  double? userRating;
  String? userNumber;
  @override
  DateTime? time;
  @override
  double? fare;
  Map<String, dynamic>? extraDetails;
  @override
  String? status;
  List<Bid>? bids;
  String? userFcmToken;
  int? driverId;
  String? driverFcmToken;
  String? driverPic;
  String? driverNumber;
  String? driverName;
  double? driverRating;
  String? vehicle;
  String? vehicleNumber;
  UserModel? driver;
  UserModel? passenger;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? otp;

  NormalRideRequest({
    super.id,
    required this.userId,
    required this.serviceId,
    required this.vehicleType,
    required this.pickupPoint,
    required this.destination,
    required this.pickupPlace,
    required this.destinationPlace,
    required this.userName,
    required this.userPic,
    required this.userRating,
    required this.userNumber,
    required this.time,
    required this.fare,
    this.extraDetails,
    required this.status,
    required this.bids,
    required this.userFcmToken,
    this.passenger,
    this.driver,
    this.driverId,
    this.driverFcmToken,
    this.driverNumber,
    this.driverName,
    this.driverPic,
    this.driverRating,
    this.vehicle,
    this.vehicleNumber,
    this.otp,
    required this.createdAt,
    required this.updatedAt,
  }) : super(
          vehicleType: vehicleType,
          fare: fare,
          status: status,
          time: time,
        );
  factory NormalRideRequest.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic>? pickupPointData = json['pickup_point'] is String
        ? jsonDecode(json['pickup_point'])
        : json['pickup_point'];
    Map<String, dynamic>? destinationData = json['destination'] is String
        ? jsonDecode(json['destination'])
        : json['destination'];
    return NormalRideRequest(
      id: json['id'],
      userId: json['user_id'] == null
          ? null
          : int.tryParse(json['user_id'].toString()),
      serviceId: json['service_id']?.toString(),
      vehicleType: json['vehicle_type']?.toString(),

      pickupPoint: pickupPointData != null
          ? {
              'latitude': pickupPointData['latitude']?.toDouble() ?? 0.0,
              'longitude': pickupPointData['longitude']?.toDouble() ?? 0.0,
            }
          : {},

      destination: destinationData != null
          ? {
              'latitude': destinationData['latitude']?.toDouble() ?? 0.0,
              'longitude': destinationData['longitude']?.toDouble() ?? 0.0,
            }
          : {},
      // pickupPoint: json['pickup_point'] is Map<String, dynamic>
      //     ? Map<String, double>.from(json['pickup_point'])
      //     : {},
      // destination: json['destination'] is Map<String, dynamic>
      //     ? Map<String, double>.from(json['destination'])
      //     : {},
      pickupPlace: json['pickup_place'] ?? "Unknown",
      destinationPlace: json['destination_place'] ?? "Unknown",
      userName: json['user_name'],
      userPic: json['user_pic'],
      userRating: json['user_rating'] == null
          ? 0
          : double.tryParse(json['user_rating'].toString()) ?? 0.0,
      userNumber: json['user_number'],
      time: json['time'] != null ? DateTime.tryParse(json['time']) : null,
      fare:
          json['fare'] != null ? double.tryParse(json['fare'].toString()) : 0.0,
      extraDetails: json['extra_details'] is Map<String, dynamic>
          ? Map<String, dynamic>.from(json['extra_details'])
          : {},
      status: json['status']?.toString(),
      bids: json['bids'] is List
          ? (json['bids'] as List)
              .map((e) => e is Map<String, dynamic> ? Bid.fromJson(e) : null)
              .whereType<Bid>()
              .toList()
          : [],
      userFcmToken: json['user_fcm_token'],
      driverId: json['driver_id'],
      driverFcmToken: json['driver_fcm_token'],
      passenger: json['passenger'] is Map<String, dynamic>
          ? UserModel.fromJson(json['passenger'])
          : null,
      driver: json['driver'] is Map<String, dynamic>
          ? UserModel.fromJson(json['driver'])
          : null,
      driverName: json['driver_name'],
      driverPic: json['driver_pic'],
      driverNumber: json['driver_number'],
      driverRating: json['driver_rating'] != null
          ? double.tryParse(json['driver_rating'].toString())
          : null,
      vehicle: json['vehicle'],
      vehicleNumber: json['vehicle_number'],
      otp: json['otp'],
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : null,
    );
  }

  // factory NormalRideRequest.fromJson(Map<String, dynamic> json) {
  //   return NormalRideRequest(
  //     id: json['id'],
  //     userId: json['user_id'] == null
  //         ? null
  //         : int.parse(json['user_id'].toString()),
  //     serviceId: json['service_id'].toString(),
  //     vehicleType: json['vehicle_type'].toString(),
  //     pickupPoint: Map<String, double>.from(json['pickup_point']),
  //     destination: Map<String, double>.from(json['destination']),
  //     pickupPlace: json['pickup_place'],
  //     destinationPlace: json['destination_place'],
  //     userName: json['user_name'],
  //     userPic: json['user_pic'],
  //     userRating: json['user_rating'] == null
  //         ? 0
  //         : double.parse(json['user_rating'].toString()),
  //     userNumber: json['user_number'],
  //     time: DateTime.parse(json['time']),
  //     fare: double.parse(json['fare'].toString()),
  //     extraDetails: json['extra_details'] != null
  //         ? Map<String, dynamic>.from(json['extra_details'])
  //         : null,
  //     status: json['status'],
  //     bids: json['bids'] == null
  //         ? []
  //         : (json['bids'] as List)
  //             .map((e) => Bid.fromJson(e as Map<String, dynamic>))
  //             .toList(),
  //     userFcmToken: json['user_fcm_token'],
  //     driverId: json['driver_id'],
  //     driverFcmToken: json['driver_fcm_token'],
  //     passenger: json['passenger'] == null
  //         ? null
  //         : UserModel.fromJson(json['passenger']),
  //     driver:
  //         json['driver'] == null ? null : UserModel.fromJson(json['driver']),
  //     driverName: json['driver_name'],
  //     driverPic: json['driver_pic'],
  //     driverNumber: json['driver_number'],
  //     driverRating: json['driver_rating'] != null
  //         ? double.parse(json['driver_rating'].toString())
  //         : null,
  //     vehicle: json['vehicle'],
  //     vehicleNumber: json['vehicle_number'],
  //     otp: json['otp'],
  //     createdAt: json['created_at'] == null
  //         ? null
  //         : DateTime.parse(json['created_at']),
  //     updatedAt: json['updated_at'] == null
  //         ? null
  //         : DateTime.parse(json['updated_at']),
  //   );
  // }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'service_id': serviceId,
      'vehicle_type': vehicleType,
      'pickup_point': pickupPoint,
      'destination': destination,
      'pickup_place': pickupPlace,
      'destination_place': destinationPlace,
      'user_name': userName,
      'user_pic': userPic,
      'user_rating': userRating,
      'user_number': userNumber,
      'time': time == null ? DateTime.now() : time!.toIso8601String(),
      'fare': fare.toString(),
      'extra_details': extraDetails,
      'status': status,
      'bids': bids == null ? {} : bids!.map((e) => e.toJson()).toList(),
      'user_fcm_token': userFcmToken,
      'driver_id': driverId,
      'driver_fcm_token': driverFcmToken,
      'driver_name': driverName,
      'driver_pic': driverPic,
      'driver_number': driverNumber,
      'driver_rating': driverRating,
      'vehicle': vehicle,
      'vehicle_number': vehicleNumber,
      'otp': otp,
    };
  }
}

class Bid {
  int rideRequestId;
  int riderId;
  double bidAmount;
  String profilePic;
  double rating;
  String name;
  String vehicle;
  String fcmToken;
  String status;

  Bid({
    required this.rideRequestId,
    required this.riderId,
    required this.bidAmount,
    required this.profilePic,
    required this.rating,
    required this.name,
    required this.vehicle,
    required this.fcmToken,
    required this.status,
  });

  factory Bid.fromJson(Map<String, dynamic> json) {
    return Bid(
      rideRequestId: json['rideRequestId'],
      riderId: json['riderId'],
      bidAmount: json['bidAmount'].toDouble(),
      profilePic: json['profilePic'],
      rating: json['rating'] == null ? 5 : json['rating'].toDouble(),
      name: json['name'],
      vehicle: json['vehicle'],
      fcmToken: json['fcmToken'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rideRequestId': rideRequestId,
      'riderId': riderId,
      'bidAmount': bidAmount,
      'profilePic': profilePic,
      'rating': rating,
      'name': name,
      'vehicle': vehicle,
      'fcmToken': fcmToken,
      'status': status,
    };
  }
}
