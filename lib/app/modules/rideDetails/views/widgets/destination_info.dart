import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/widgets/route_indicator.dart';

class DestinationInfo extends StatelessWidget {
  const DestinationInfo({
    super.key,
    required this.pickUpPoint,
    required this.destination,
    this.pickupTime,
    this.destinationTime,
  });
  final String pickUpPoint;
  final String destination;
  final String? pickupTime;
  final String? destinationTime;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Visibility(
              visible: pickupTime != null,
              child: const Row(
                children: [
                  Text(
                    "08:20 PM",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Row(
              children: [
                Visibility(
                  visible: destinationTime != null,
                  child: const Text(
                    "09:30 PM",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(
          width: 10,
        ),
        const RouteIndicator(),
        const SizedBox(
          width: 10,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: Get.width * 0.80,
              child: Text(
                pickUpPoint,
                softWrap: true,
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            SizedBox(
              width: Get.width * 0.80,
              child: Text(
                destination,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        )
      ],
    );
  }
}
