import 'service_vehicle_model.dart';

// class Service {
//   final String id;
//   final String name;
//   final String type;
//   final String? description;
//   final String imageUrl;
//   final List<ServiceVehicle>? vehicles;

//   Service({
//     required this.id,
//     required this.name,
//     required this.type,
//     this.description,
//     required this.imageUrl,
//     this.vehicles,
//   });

//   factory Service.fromJson(Map<String, dynamic> json) {
//     return Service(
//       id: json['id'].toString(),
//       name: json['name'],
//       type: json['type'],
//       description: json['description'],
//       imageUrl: json['imageUrl'],
//       vehicles: (json['vehicles'] as List<dynamic>?)
//           ?.map((vehicle) => ServiceVehicle.fromJson(vehicle))
//           .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'type': type,
//       'description': description,
//       'imageUrl': imageUrl,
//       'vehicles': vehicles?.map((vehicle) => vehicle.toJson()).toList(),
//     };
//   }
// }
class Service {
  final String id;
  final String name;
  final String type;
  final String? description;
  final String imageUrl;
  final DateTime createdAt;
  final List<ServiceVehicle>? vehicles;

  Service({
    required this.id,
    required this.name,
    required this.type,
    this.description,
    required this.imageUrl,
    required this.createdAt,
    this.vehicles,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'].toString(),
      name: json['name'],
      type: json['type'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      createdAt: DateTime.parse(json['created_at']),
      vehicles: (json['vehicles'] as List<dynamic>?)
          ?.map((vehicle) => ServiceVehicle.fromJson(vehicle))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'description': description,
      'imageUrl': imageUrl,
      'created_at': createdAt.toIso8601String(),
      'vehicles': vehicles?.map((vehicle) => vehicle.toJson()).toList(),
    };
  }
}
