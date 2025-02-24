import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';

class RidePrice extends StatelessWidget {
  const RidePrice({
    super.key,
    required this.price,
  });
  final String price;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "Per seat Price",
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(color: darkGreyColor),
        ),
        const Spacer(),
        Text(
          "Tk: $price",
          style: const TextStyle(
            fontSize: 16,
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
