import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';

class AboutAsh extends StatelessWidget {
  const AboutAsh({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: lightGreyColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "About Ash Foundation",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            "Ash Foundation is a non-profit organization that provides paid/non-paid rides to the people in need. We are here to help you reach your destination safely and on time.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
