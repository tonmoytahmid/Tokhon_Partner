import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';

import '../../../../services/call_service.dart';

class ContactDriver extends StatelessWidget {
  const ContactDriver({
    super.key,
    required this.number,
  });
  final String number;
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(width: 10),
        Text("Contact Driver", style: Theme.of(context).textTheme.bodyMedium),
        const Spacer(),
        IconButton(
          onPressed: () {
            callNumber(number);
          },
          icon: const Icon(
            Icons.call,
            color: primaryColor,
            size: 35,
          ),
        ),
      ],
    );
  }
}
