import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';

import '../services/formatdate.dart';

class RideInfoCard extends StatelessWidget {
  final String? departureTime;
  final String departureLocation;
  final String? arrivalTime;
  final String arrivalLocation;
  final String price;
  final String driverName;
  final double driverRating;
  final String driverpic;
  final int? seat;
  final VoidCallback onTap;

  const RideInfoCard({
    super.key,
    this.departureTime,
    required this.departureLocation,
    this.arrivalTime,
    required this.arrivalLocation,
    required this.price,
    required this.driverName,
    required this.driverRating,
    required this.onTap,
    required this.driverpic,
    this.seat,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: whiteColor,
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PickDest(
                      departureLocation: departureLocation,
                      arrivalLocation: arrivalLocation),
                  const Spacer(),
                  Text(
                    "৳$price",
                    style: const TextStyle(
                      color:
                          primaryColor, // replace primaryColor with Colors.blue or your desired color
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: departureTime != null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(Icons.date_range_rounded,
                          size: 15,
                          color:
                              primaryColor), // replace primaryColor with Colors.blue or your desired color
                      const SizedBox(width: 4),
                      Text(
                          departureTime != null
                              ? formatDateTime(departureTime!)
                              : '',
                          softWrap: true,
                          overflow: TextOverflow.ellipsis),
                      const Spacer(),
                      const Icon(Icons.airline_seat_recline_normal_sharp,
                          size: 15, color: primaryColor),
                      const SizedBox(width: 4),
                      Text(
                        "$seat seats Available",
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 24),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.network(
                      driverpic,
                      height: 50,
                      width: 50,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            driverName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.verified,
                            color:
                                primaryColor, // replace blueColor with Colors.blue or your desired color
                            size: 20,
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.star,
                            color: Color.fromARGB(255, 198, 183, 42),
                            size: 20,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            driverRating.toString(),
                            style: const TextStyle(
                                color:
                                    greyColor), // replace greyColor with Colors.grey or your desired color
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PickDest extends StatelessWidget {
  const PickDest({
    super.key,
    required this.departureLocation,
    required this.arrivalLocation,
  });

  final String departureLocation;
  final String arrivalLocation;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.person_pin,
                size: 15,
                color:
                    primaryColor), // replace primaryColor with Colors.blue or your desired color
            const SizedBox(width: 4),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: Text(departureLocation,
                  softWrap: true, overflow: TextOverflow.ellipsis),
            )
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            // Text(
            //   arrivalTime,
            //   style: const TextStyle(fontWeight: FontWeight.bold),
            // ),
            // const SizedBox(width: 16),
            const Icon(Icons.pin_drop_outlined,
                size: 15,
                color:
                    primaryColor), // replace primaryColor with Colors.blue or your desired color
            const SizedBox(width: 4),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: Text(arrivalLocation,
                  softWrap: true, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
      ],
    );
  }
}
