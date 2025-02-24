// ignore_for_file: overridden_fields

import 'package:ridedriver/app/model/user_model.dart';

import 'combinedride.dart';

class RideSharingModel extends Ride {
  @override
  int? id;
  int? driverId;
  String? vehicle;
  String? vehicleNumber;
  int? availableSeats;
  int? totalSeats;
  String? perSeatPrice;
  Location? pickupPoint;
  Location? destinationPoint;
  List<List<double>>? polyline;
  String? rideTime;
  @override
  String? status;
  String? createdAt;
  String? updatedAt;
  List<RideSharingRequest>? rideSharingRequests; // Nullable
  UserModel? driver; // Nullable

  RideSharingModel({
    required this.id,
    this.driverId,
    this.vehicle,
    this.vehicleNumber,
    this.availableSeats,
    this.totalSeats,
    this.perSeatPrice,
    required this.pickupPoint,
    required this.destinationPoint,
    this.polyline,
    this.rideTime,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.rideSharingRequests, // Optional field
    this.driver, // Optional field
  }) : super(
          vehicleType: vehicle,
          fare: perSeatPrice == null ? 0.0 : double.parse(perSeatPrice),
          status: status,
          time: rideTime == null ? null : DateTime.parse(rideTime),
        );

  factory RideSharingModel.fromJson(Map<String, dynamic> json) {
    return RideSharingModel(
      id: json['id'],
      driverId: json['driver_id'],
      vehicle: json['vehicle'],
      vehicleNumber: json['vehicle_number'],
      availableSeats: json['available_seats'],
      totalSeats: json['total_seats'],
      perSeatPrice: json['per_seat_price'],
      pickupPoint: json['pickup_point'] == null
          ? null
          : Location.fromJson(json['pickup_point']),
      destinationPoint: json['destination_point'] == null
          ? null
          : Location.fromJson(json['destination_point']),
      polyline: json['polyline'] == null
          ? null
          : (json['polyline'] as List)
              .map((coords) => List<double>.from(coords))
              .toList(),
      rideTime: json['ride_time'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      rideSharingRequests: json['RideSharingRequests'] != null
          ? (json['RideSharingRequests'] as List)
              .map((req) => RideSharingRequest.fromJson(req))
              .toList()
          : null, // Nullable handling
      driver: json['driver'] != null
          ? UserModel.fromJson(json['driver'])
          : null, // Nullable handling
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driver_id': driverId,
      'vehicle': vehicle,
      'vehicle_number': vehicleNumber,
      'available_seats': availableSeats,
      'total_seats': totalSeats,
      'per_seat_price': perSeatPrice,
      'pickup_point': pickupPoint!.toJson(),
      'destination_point': destinationPoint!.toJson(),
      'polyline':
          polyline == null ? [] : polyline!.map((coords) => coords).toList(),
      'ride_time': rideTime,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'RideSharingRequests': rideSharingRequests
          ?.map((req) => req.toJson())
          .toList(), // Nullable handling
      'driver': driver?.toJson(), // Nullable handling
    };
  }
}

class Location {
  double lat;
  double lng;
  String address;

  Location({
    required this.lat,
    required this.lng,
    required this.address,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      lat: json['lat'].toDouble(),
      lng: json['lng'].toDouble(),
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
      'address': address,
    };
  }
}

class RideSharingRequest extends Ride {
  @override
  int? id;
  int? rideSharingId;
  int? passengerId;
  UserModel? passenger;
  int? requestedSeats;
  Location pickupPoint;
  Location destinationPoint;
  String? note;
  @override
  double? fare;
  @override
  String? status;
  String? createdAt;
  String? updatedAt;
  RideSharingModel? ride;

  RideSharingRequest({
    required this.id,
    required this.rideSharingId,
    required this.passengerId,
    required this.requestedSeats,
    required this.pickupPoint,
    required this.destinationPoint,
    required this.note,
    required this.status,
    this.ride,
    this.fare,
    this.passenger,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RideSharingRequest.fromJson(Map<String, dynamic> json) {
    return RideSharingRequest(
      id: json['id'],
      rideSharingId: json['ride_sharing_id'],
      passengerId: json['passenger_id'],
      requestedSeats: json['requested_seats'],
      pickupPoint: Location.fromJson(json['pickup_point']),
      destinationPoint: Location.fromJson(json['destination_point']),
      fare: double.tryParse(json['fare'].toString()),
      note: json['note'],
      status: json['status'],
      passenger: json['passenger'] != null
          ? UserModel.fromJson(json['passenger'])
          : null, // Nullable handling
      ride: json['ride'] != null
          ? RideSharingModel.fromJson(json['ride'])
          : null, // Nullable handling
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ride_sharing_id': rideSharingId,
      'passenger_id': passengerId,
      'requested_seats': requestedSeats,
      'pickup_point': pickupPoint.toJson(),
      'destination_point': destinationPoint.toJson(),
      'note': note,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
