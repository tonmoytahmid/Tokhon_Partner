class RideRequest {
  int id;
  int userId;
  String serviceId;
  String vehicleType;
  Map<String, double> pickupPoint;
  Map<String, double> destination;
  String pickupPlace;
  String destinationPlace;
  String userName;
  String userPic;
  double userRating;
  String userNumber;
  DateTime time;
  double fare;
  Map<String, dynamic> extraDetails;
  String status;
  List<Bid> bids;
  String userFcmToken;
  int? driverId;
  String? driverFcmToken;
  String? driverPic;
  String? driverNumber;
  String? driverName;
  double? driverRating;
  String? vehicle;
  String? vehicleNumber;
  DateTime createdAt;
  DateTime updatedAt;
  int? otp;

  RideRequest({
    required this.id,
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
    required this.extraDetails,
    required this.status,
    required this.bids,
    required this.userFcmToken,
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
  });

  factory RideRequest.fromJson(Map<String, dynamic> json) {
    return RideRequest(
      id: json['id'],
      userId:
          json['user_id'] != null ? int.parse(json['user_id'].toString()) : 1,
      serviceId: json['service_id'].toString(),
      vehicleType: json['vehicle_type'],
      pickupPoint: Map<String, double>.from(json['pickup_point']),
      destination: Map<String, double>.from(json['destination']),
      pickupPlace: json['pickup_place'],
      destinationPlace: json['destination_place'],
      userName: json['user_name'],
      userPic: json['user_pic'],
      userRating: double.parse(json['user_rating'].toString()),
      userNumber: json['user_number'],
      time: DateTime.parse(json['time']),
      fare: double.parse(json['fare'].toString()),
      extraDetails: Map<String, dynamic>.from(json['extra_details']),
      status: json['status'],
      bids: (json['bids'] as List)
          .map((e) => Bid.fromJson(e as Map<String, dynamic>))
          .toList(),
      userFcmToken: json['user_fcm_token'],
      driverId: json['driver_id'],
      driverFcmToken: json['driver_fcm_token'],
      driverName: json['driver_name'],
      driverPic: json['driver_pic'],
      driverNumber: json['driver_number'],
      driverRating: json["driver_rating"] == null
          ? null
          : double.parse(json["driver_rating"].toString()),
      vehicle: json['vehicle'],
      vehicleNumber: json['vehicle_number'],
      otp: json["otp"],
      createdAt: DateTime.parse(
          json['created_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(
          json['updated_at'] ?? DateTime.now().toIso8601String()),
    );
  }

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
      'time': time.toIso8601String(),
      'fare': fare.toString(),
      'extra_details': extraDetails,
      'status': status,
      'bids': bids.map((e) => e.toJson()).toList(),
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
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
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
