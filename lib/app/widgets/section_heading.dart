import 'package:flutter/material.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.sectionName,
    required this.onViewAll,
  });
  final String sectionName;
  final Function() onViewAll;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(sectionName, style: Theme.of(context).textTheme.displayLarge),
        GestureDetector(
          onTap: onViewAll,
          child: Text(
            "View All",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        )
      ],
    );
  }
}
