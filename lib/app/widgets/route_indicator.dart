import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';

class RouteIndicator extends StatelessWidget {
  const RouteIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CircleAvatar(
          radius: 5,
          backgroundColor: primaryColor,
          child: CircleAvatar(
            radius: 3,
            backgroundColor: whiteColor,
          ),
        ),
        Container(
          height: 24,
          width: 2,
          color: Colors.red,
        ),
        const CircleAvatar(
          radius: 5,
          backgroundColor: Colors.red,
          child: CircleAvatar(
            radius: 3,
            backgroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
