import 'package:flutter/material.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/const/const.dart';

class DriverProfile extends StatelessWidget {
  const DriverProfile(
      {super.key,
      required this.name,
      required this.rating,
      this.image,
      this.id});
  final String name;
  final double rating;
  final String? image;
  final int? id;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: secondaryColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.verified, color: blueColor),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.green),
                  Text(
                    rating.toString(),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: image != null && image != ""
                    ? Image.network(
                        image ?? AppConst.profilePic,
                        fit: BoxFit.fill,
                        height: 40,
                        width: 40,
                      )
                    : const Icon(Icons.person, color: whiteColor),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.arrow_forward_ios, size: 16, color: greyColor),
            ],
          ),
        ],
      ),
    );
  }
}
