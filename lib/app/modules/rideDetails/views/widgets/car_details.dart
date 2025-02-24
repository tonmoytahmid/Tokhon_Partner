import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';

class CarDetails extends StatelessWidget {
  const CarDetails({
    super.key,
    required this.vehicleModel,
    required this.vehicleColor,
    required this.vehicleNumber,
  });
  final String? vehicleModel;
  final String? vehicleColor;
  final String? vehicleNumber;
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        //car details
        const Icon(
          Icons.directions_car,
          color: primaryColor,
          size: 35,
        ),
        const SizedBox(width: 10),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(vehicleModel ?? "Toyota Corolla"),
            Text(vehicleNumber ?? "cha 1234"),
            //   Text(vehicleColor ?? "Red"),
          ],
        ),
      ],
    );
  }
}
