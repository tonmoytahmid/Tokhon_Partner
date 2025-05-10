import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';
import 'package:ridedriver/app/widgets/custom_text_field.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import 'package:ridedriver/const/const.dart';
import '../../../model/normal_ride_request_model.dart';

import '../../rideDetails/views/widgets/destination_info.dart';
import '../../rideDetails/views/widgets/driver_profile.dart';
import '../controllers/finishride_controller.dart';

class FinishrideView extends GetView<FinishrideController> {
  const FinishrideView({super.key});
  @override
  Widget build(BuildContext context) {
    NormalRideRequest rideInfo = Get.arguments;
    controller.rideInfo = rideInfo;

    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const BackAppBar(),
          const SizedBox(
            height: 33,
          ),
          Text(
            "thanks_ride_finishing_message"
                .trParams({"name": rideInfo.userName!}),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            "We hope you enjoyed your ride..".tr,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(
            height: 20,
          ),
          //total fare
          Row(
            children: [
              Text(
                "Total Fare".tr,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Spacer(),
              Text(
                //   "Tk ${rideInfo.fare}",
                "tk_amount".trParams({"amount": rideInfo.fare.toString()}),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          //destination

          DestinationInfo(
            pickUpPoint: rideInfo.pickupPlace,
            destination: rideInfo.destinationPlace,
          ),
          const SizedBox(
            height: 20,
          ),
          const Divider(
            color: lightGreyColor,
          ),
          const SizedBox(
            height: 20,
          ),
          DriverProfile(
            image: rideInfo.userPic ?? AppConst.profilePic,
            id: rideInfo.userId,
            name: rideInfo.userName!,
            rating: rideInfo.userRating!,
          ),
          const SizedBox(
            height: 20,
          ),
          Text("Share your experience".tr,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(
            height: 20,
          ),
          RatingBar.builder(
            initialRating: controller.rating.value,
            itemCount: 5,
            itemBuilder: (context, index) {
              switch (index) {
                case 0:
                  return const Icon(
                    Icons.sentiment_very_dissatisfied,
                    color: Colors.red,
                  );
                case 1:
                  return const Icon(
                    Icons.sentiment_dissatisfied,
                    color: Colors.redAccent,
                  );
                case 2:
                  return const Icon(
                    Icons.sentiment_neutral,
                    color: Colors.amber,
                  );
                case 3:
                  return const Icon(
                    Icons.sentiment_satisfied,
                    color: Colors.lightGreen,
                  );
                case 4:
                  return const Icon(
                    Icons.sentiment_very_satisfied,
                    color: Colors.green,
                  );
              }
              return Container();
            },
            onRatingUpdate: (rating) {
              controller.rating;
            },
          ),
          const SizedBox(
            height: 20,
          ),
          CustomTextField(
            textController: controller.reviewController,
            text: "Write a review".tr,
            maxline: 4,
          ),
          const SizedBox(
            height: 20,
          ),
          PrimaryBtn(
              isActive: true,
              onPress: () {
                controller.submitRating();
              },
              isLoading: false,
              height: 45,
              width: 100)
        ]).paddingSymmetric(horizontal: 16, vertical: 10),
      ),
    ));
  }
}
