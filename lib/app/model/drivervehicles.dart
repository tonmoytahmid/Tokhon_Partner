//driver vehicle model
class DriverVehicle {
  final int? id;
  final int? driverId;
  final String vehicleTypeId;
  final String? vehicleTypeName;
  final String? description;
  final String image;
  final Documents documents;
  final bool verified;
  final VehicleDetails vehicleDetails;
  final String status;
  final ExtraOptions? extraOptions;

  DriverVehicle({
    this.id,
    this.driverId,
    required this.vehicleTypeId,
    this.vehicleTypeName,
    this.description,
    required this.image,
    required this.documents,
    required this.verified,
    required this.vehicleDetails,
    required this.status,
    this.extraOptions,
  });
  factory DriverVehicle.fromJson(Map<String, dynamic> json) {
    return DriverVehicle(
      id: json['id'],
      driverId: json['driverId'],
      vehicleTypeId: json['vehicleTypeId'].toString(),
      vehicleTypeName: json['vehicleTypeName'] ?? '',
      description: json['description'],
      image: json['image'],
      documents: json['documents'] is Map<String, dynamic>
          ? Documents.fromJson(json['documents'])
          : Documents(
              drivingLicense: '',
              drivingLicenceNumber: '',
              nid: '',
              vehiclePicFront: '',
            ),
      verified: json['verified'].toString().toLowerCase() == 'true',
      vehicleDetails: json['vehicleDetails'] is Map<String, dynamic>
          ? VehicleDetails.fromJson(json['vehicleDetails'])
          : VehicleDetails(
              number: '',
              model: '',
              year: 0,
              color: '',
            ),
      // vehicleDetails: VehicleDetails.fromJson(json['vehicleDetails']),
      status: json['status'],
      extraOptions: json['extraOptions'] != null &&
              json['extraOptions'] is Map<String, dynamic>
          ? ExtraOptions.fromJson(json['extraOptions'])
          : ExtraOptions(
              capacity: 'Unknown',
              features: [],
            ),
      // extraOptions: json['extraOptions'] != null
      //     ? ExtraOptions.fromJson(json['extraOptions'])
      //     : null,
    );
  }
  // factory DriverVehicle.fromJson(Map<String, dynamic> json) {
  //   return DriverVehicle(
  //     id: json['id'],
  //     driverId: json['driverId'],
  //     vehicleTypeId: json['vehicleTypeId'].toString(),
  //     vehicleTypeName: json['vehicleTypeName'] ?? '',
  //     description: json['description'],
  //     image: json['image'],
  //     documents: Documents.fromJson(json['documents']),
  //     verified: json['verified'].toString().toLowerCase() == 'true',
  //     vehicleDetails: VehicleDetails.fromJson(json['vehicleDetails']),
  //     status: json['status'],
  //     extraOptions: json['extraOptions'] != null
  //         ? ExtraOptions.fromJson(json['extraOptions'])
  //         : null,
  //   );
  // }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driverId': driverId,
      'vehicleTypeId': vehicleTypeId,
      'vehicleTypeName': vehicleTypeName,
      'description': description,
      'image': image,
      'documents': documents.toJson(),
      'verified': verified,
      'vehicleDetails': vehicleDetails.toJson(),
      'status': status,
      'extraOptions': extraOptions?.toJson(),
    };
  }
}

class VehicleDetails {
  final String number;
  final String model;
  final int year;
  final String color;

  VehicleDetails({
    required this.number,
    required this.model,
    required this.year,
    required this.color,
  });

  factory VehicleDetails.fromJson(Map<String, dynamic> json) {
    return VehicleDetails(
      number: json['number'],
      model: json['model'],
      year: json['year'],
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'model': model,
      'year': year,
      'color': color,
    };
  }
}

class Documents {
  final String drivingLicense;
  final String drivingLicenceNumber;
  final String nid;
  final String vehiclePicFront;

  Documents({
    required this.drivingLicense,
    required this.drivingLicenceNumber,
    required this.nid,
    required this.vehiclePicFront,
  });

  factory Documents.fromJson(Map<String, dynamic> json) {
    return Documents(
      drivingLicense: json['drivingLicense'],
      drivingLicenceNumber: json['drivingLicenceNumber'],
      nid: json['nid'],
      vehiclePicFront: json['vehiclePicFront'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'drivingLicense': drivingLicense,
      'drivingLicenceNumber': drivingLicenceNumber,
      'nid': nid,
      'vehiclePicFront': vehiclePicFront,
    };
  }
}

class ExtraOptions {
  final String capacity;
  final List<String> features;

  ExtraOptions({
    required this.capacity,
    required this.features,
  });

  factory ExtraOptions.fromJson(Map<String, dynamic> json) {
    return ExtraOptions(
      capacity: json['capacity'],
      features: List<String>.from(json['features']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'capacity': capacity,
      'features': features,
    };
  }
}
