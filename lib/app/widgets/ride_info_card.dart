import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';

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
  final Widget? content;
  final String information;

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
    this.content,
    this.information = "",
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
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PickDest(
                      departureLocation: departureLocation,
                      arrivalLocation: arrivalLocation),
                  // const Spacer(),
                  // Text(
                  //   "৳$price",
                  //   style: const TextStyle(
                  //     color:
                  //         primaryColor, // replace primaryColor with Colors.blue or your desired color
                  //     fontWeight: FontWeight.bold,
                  //   ),
                  // ),
                ],
              ),
              // Text(information, softWrap: true, overflow: TextOverflow.visible),
              Visibility(
                visible: departureTime != null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(Icons.date_range_rounded,
                          size: 15, color: primaryColor),
                      const SizedBox(width: 4),
                      Text(departureTime ?? "",
                          softWrap: true, overflow: TextOverflow.ellipsis),
                      const Spacer(),
                      seat == 0
                          ? const SizedBox()
                          : const Icon(Icons.airline_seat_recline_normal_sharp,
                              size: 15, color: primaryColor),
                      const SizedBox(width: 4),
                      seat == 0
                          ? const SizedBox()
                          : Text(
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
                          SizedBox(
                            width: 120, // you can adjust this width as needed
                            child: Text(
                              driverName,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.verified,
                            color: primaryColor,
                            size: 20,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    // title: const Text("Driver Information"),
                                    backgroundColor: Colors.white,
                                    content: content,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    actions: [
                                      TextButton(
                                        style: TextButton.styleFrom(
                                          backgroundColor: primaryColor,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 8),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                        ),
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                        child: Text("Close".tr),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: Text(
                              "Bid in"
                                  .tr, // replace 'tr' with your localization method if needed
                              // style: TextStyle(
                              //   color: primaryColor,
                              //   fontWeight: FontWeight.w500,
                              // ),
                            ),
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
                size: 20,
                color:
                    primaryColor), // replace primaryColor with Colors.blue or your desired color
            const SizedBox(width: 4),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: Text(departureLocation,
                  softWrap: true, overflow: TextOverflow.visible),
            )
          ],
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            // Text(
            //   arrivalTime,
            //   style: const TextStyle(fontWeight: FontWeight.bold),
            // ),
            // const SizedBox(width: 16),
            const Icon(Icons.pin_drop, 
                color: Colors
                    .black), // replace primaryColor with Colors.blue or your desired color
            const SizedBox(width: 4),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: Text(arrivalLocation,
                  softWrap: true, overflow: TextOverflow.visible),
            ),
          ],
        ),
      ],
    );
  }
}
