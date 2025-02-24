import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';

class SeatInfo extends StatelessWidget {
  const SeatInfo({
    super.key,
    required this.availableSeat,
  });
  final String availableSeat;
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Icon(
          Icons.people_outline,
          color: primaryColor,
          size: 35,
        ),
        const SizedBox(width: 10),
        Text("$availableSeat seat available",
            style: Theme.of(context).textTheme.bodyMedium),
        const Spacer(),
        const Icon(Icons.arrow_forward_ios, size: 16, color: greyColor),
      ],
    );
  }
}
