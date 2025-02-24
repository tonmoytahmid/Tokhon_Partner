import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';

class RefferAFriend extends StatelessWidget {
  const RefferAFriend({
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
            "Refer a friend",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            "Refer a friend to get discount on your next ride. Share your referral code with your friends and family.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "ASH123",
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                              color: whiteColor,
                            ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, color: whiteColor),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
