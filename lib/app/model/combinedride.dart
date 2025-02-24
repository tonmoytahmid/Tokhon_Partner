import 'normal_ride_request_model.dart';
import 'ride_sharing_model.dart';

abstract class Ride {
  int? id;
  String? vehicleType;
  double? fare;
  String? status;
  DateTime? time;

  Ride({
    this.id,
    this.vehicleType,
    this.fare,
    this.status,
    this.time,
  });

  // Factory method to deserialize based on the "type" field
  factory Ride.fromJson(Map<String, dynamic> json) {
    switch (json['type']) {
      case 'NormalRide':
        return NormalRideRequest.fromJson(json);
      case 'ShareRide':
        return RideSharingModel.fromJson(json);
      case 'ShareRideRequest':
        return RideSharingRequest.fromJson(json);
      default:
        throw Exception('Unknown ride type');
    }
  }
}
