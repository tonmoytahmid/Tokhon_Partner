// class ServiceVehicle {
//   final String id;
//   final String serviceId;
//   final String vehicleTypeId;
//   final String name;
//   final String vehicleTypeName;
//   final String description;
//   final String image;
//   final Map<String, dynamic>? extraOptions;
//   final double perKm;
//   final int? commission;
//   final int? referralCommission;
//   final int? serviceCharge;
//   final bool enabled;
//   final int capacity;
//   final bool outsideCity;
//   final bool? labourAvailable;

//   ServiceVehicle(
//       {required this.id,
//       required this.serviceId,
//       required this.vehicleTypeId,
//       required this.name,
//       required this.vehicleTypeName,
//       required this.description,
//       required this.image,
//       this.extraOptions,
//       required this.perKm,
//       this.commission,
//       this.referralCommission,
//       this.serviceCharge,
//       required this.enabled,
//       required this.capacity,
//       required this.outsideCity,
//       this.labourAvailable});

//   factory ServiceVehicle.fromJson(Map<String, dynamic> json) {
//     return ServiceVehicle(
//         id: json['id'].toString(),
//         serviceId: json['serviceId'].toString(),
//         vehicleTypeId: json['vehicleTypeId'].toString(),
//         name: json['name'],
//         vehicleTypeName: json['vehicleTypeName'],
//         description: json['description'],
//         image: json['image'],
//         extraOptions: json['extraOptions'] != null
//             ? Map<String, dynamic>.from(json['extraOptions'])
//             : null,
//         perKm: (json['perKm'] as num).toDouble(),
//         commission: json['commission'],
//         referralCommission: json['referral_commission'],
//         serviceCharge: json['service_charge'],
//         enabled: json['enabled'],
//         capacity: json['capacity'],
//         outsideCity: json['outsideCity'],
//         labourAvailable: json['labourAvailable']);
//   }
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'serviceId': serviceId,
//       'vehicleTypeId': vehicleTypeId,
//       'name': name,
//       'vehicleTypeName': vehicleTypeName,
//       'description': description,
//       'image': image,
//       'extraOptions': extraOptions,
//       'perKm': perKm,
//       'commission': commission,
//       'referral_commission': referralCommission,
//       'service_charge': serviceCharge,
//       'enabled': enabled,
//       'capacity': capacity,
//       'outsideCity': outsideCity,
//       'labourAvailable': labourAvailable
//     };
//   }
// }

import 'dart:convert';

import 'package:get/get.dart';

class ServiceVehicle {
  final String id;
  final String serviceId;
  final String vehicleTypeId;
  final String name;
  final String vehicleTypeName;
  final String description;
  final String image;
  final Map<String, dynamic>? extraOptions;
  final double perKm;
  final int? commission;
  final int? referralCommission;
  final int? serviceCharge;
  final bool enabled;
  final int capacity;
  final bool outsideCity;
  final bool? labourAvailable;

  ServiceVehicle({
    required this.id,
    required this.serviceId,
    required this.vehicleTypeId,
    required this.name,
    required this.vehicleTypeName,
    required this.description,
    required this.image,
    this.extraOptions,
    required this.perKm,
    this.commission,
    this.referralCommission,
    this.serviceCharge,
    required this.enabled,
    required this.capacity,
    required this.outsideCity,
    this.labourAvailable,
  });
  factory ServiceVehicle.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic>? parsedExtraOptions;

    if (json['extraOptions'] != null) {
      if (json['extraOptions'] is String) {
        try {
          var decoded = jsonDecode(json['extraOptions']);

          if (decoded is Map<String, dynamic>) {
            parsedExtraOptions = decoded;
          } else if (decoded is List) {
            parsedExtraOptions = {
              for (int i = 0; i < decoded.length; i++) '$i': decoded[i]
            };
          }
        } catch (e) {
          Get.showSnackbar(GetSnackBar(
            title: "Error",
            message: e.toString(),
            duration: const Duration(seconds: 2),
          ));
        }
      } else if (json['extraOptions'] is Map) {
        parsedExtraOptions = Map<String, dynamic>.from(json['extraOptions']);
      }
    }

    return ServiceVehicle(
      id: json['id'].toString(),
      serviceId: json['serviceId'].toString(),
      vehicleTypeId: json['vehicleTypeId'].toString(),
      name: json['name'] ?? "",
      vehicleTypeName: json['vehicleTypeName'] ?? "",
      description: json['description'] ?? "",
      image: json['image'] ?? "",
      extraOptions: parsedExtraOptions,
      perKm: (json['perKm'] as num).toDouble(),
      commission: json['commission'] ?? 0,
      referralCommission: json['referral_commission'] ?? 0,
      serviceCharge: json['service_charge'] ?? 0,
      enabled: json['enabled'],
      capacity: json['capacity'],
      outsideCity: json['outsideCity'],
      labourAvailable: json['labourAvailable'],
    );
  }
  // factory ServiceVehicle.fromJson(Map<String, dynamic> json) {
  //   return ServiceVehicle(
  //     id: json['id'].toString(),
  //     serviceId: json['serviceId'].toString(),
  //     vehicleTypeId: json['vehicleTypeId'].toString(),
  //     name: json['name'],
  //     vehicleTypeName: json['vehicleTypeName'],
  //     description: json['description'],
  //     image: json['image'],
  //     extraOptions: json['extraOptions'] != null
  //         ? (json['extraOptions'] is String
  //             ? jsonDecode(json['extraOptions'])
  //             : Map<String, dynamic>.from(json['extraOptions']))
  //         : null,
  //     perKm: (json['perKm'] as num).toDouble(),
  //     commission: json['commission'],
  //     referralCommission: json['referral_commission'],
  //     serviceCharge: json['service_charge'],
  //     enabled: json['enabled'],
  //     capacity: json['capacity'],
  //     outsideCity: json['outsideCity'],
  //     labourAvailable: json['labourAvailable'],
  //   );
  // }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceId': serviceId,
      'vehicleTypeId': vehicleTypeId,
      'name': name,
      'vehicleTypeName': vehicleTypeName,
      'description': description,
      'image': image,
      'extraOptions': extraOptions != null ? jsonEncode(extraOptions) : null,
      'perKm': perKm,
      'commission': commission,
      'referral_commission': referralCommission,
      'service_charge': serviceCharge,
      'enabled': enabled,
      'capacity': capacity,
      'outsideCity': outsideCity,
      'labourAvailable': labourAvailable,
    };
  }
}
