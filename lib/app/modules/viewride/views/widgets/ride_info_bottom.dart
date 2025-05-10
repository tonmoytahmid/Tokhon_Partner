import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/modules/viewride/controllers/viewride_controller.dart';
import 'package:ridedriver/app/widgets/custom_text_field.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import 'package:ridedriver/const/const.dart';

import '../../../../services/call_service.dart';

class RideInfoBottom extends StatelessWidget {
  const RideInfoBottom({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ViewrideController>();

    return Container(
      width: Get.width,
      decoration: const BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            height: 16,
          ),
          Row(
            children: [
              Obx(() => Text(
                  controller.isLoading.value
                      ? "Anything known"
                      : controller.rideStatusMessage().tr,
                  style: Theme.of(context).textTheme.titleMedium)),
              // const Spacer(),
              // const Text(
              //   "2 min",
              // )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: controller.isLoading.value
                    ? const Icon(Icons.person)
                    : Image.network(
                        controller.isDriverView
                            ? (controller.rideDetails.userPic?.isNotEmpty ==
                                    true
                                ? controller.rideDetails.userPic!
                                : AppConst.profilePic)
                            : (controller.rideDetails.driverPic?.isNotEmpty ==
                                    true
                                ? controller.rideDetails.driverPic!
                                : AppConst.profilePic),
                        // controller.isDriverView
                        //     ? controller.rideDetails.userPic ??
                        //         AppConst.profilePic
                        //     : controller.rideDetails.driverPic ??
                        //         AppConst.profilePic,
                        height: 50,
                        width: 50,
                        fit: BoxFit.fill,
                      ),
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      controller.isLoading.value
                          ? "Driver Name"
                          : controller.isDriverView
                              ? controller.rideDetails.userName ?? ""
                              : controller.rideDetails.driverName ??
                                  "driver name",
                      style: Theme.of(context).textTheme.titleMedium),
                  // /const SizedBox(height: ),
                  controller.isLoading.value
                      ? const Text("vehicle info")
                      : controller.isDriverView
                          ? Text("${controller.rideDetails.userRating}🌟")
                          : Text(
                              controller.rideDetails.vehicle ?? "vehicle info",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(color: greyColor)),
                ],
              ),
              const Spacer(),
              Visibility(
                visible: controller.isLoading.value
                    ? true
                    : !controller.isDriverView,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                      color: darkGreyColor,
                      borderRadius: BorderRadius.circular(10)),
                  child: Text(
                      controller.isLoading.value
                          ? "otp 1234"
                          : "OTP ${controller.rideDetails.otp ?? 1234}",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: whiteColor)),
                ),
              )
            ],
          ),
          const SizedBox(height: 10),
          controller.isLoading.value
              ? const SizedBox(height: 5)
              : Visibility(
                  visible: !controller.isLoading.value &&
                      controller.rideDetails.extraDetails!["recieverName"] !=
                          null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        title: Text(
                            "Reciever Name: ${controller.rideDetails.extraDetails!["recieverName"]}"),
                        subtitle: Text(
                            "Address:${controller.rideDetails.extraDetails!["recieverAddress"]}"),
                        trailing: SmallButton(
                          onTap: () {},
                          icon: Icons.call,
                        ),
                      ),
                    ],
                  )),
          Obx(() => Visibility(
                visible: controller.lastMessage.value.name.isNotEmpty,
                child: ListTile(
                  leading: Text(controller.lastMessage.value.role),
                  title: Text(controller.lastMessage.value.message),
                ),
              )),
          Row(
            children: [
              Expanded(
                  //width: Get.width * 0.6,
                  child: CustomTextField(
                text: controller.isLoading.value
                    ? "Message to "
                    : controller.isDriverView
                        ? "Message to Passenger"
                        : "Message to Rider",
                textController: controller.message,
              )),
              const SizedBox(
                width: 10,
              ),
              SmallButton(
                onTap: () {
                  controller.sendMessage();
                },
                icon: Icons.send,
              ),
              const SizedBox(
                width: 10,
              ),
              SmallButton(
                onTap: () {
                  if (controller.isDriverView) {
                    callNumber(controller.rideDetails.userNumber.toString());
                  } else {
                    callNumber(controller.rideDetails.driverNumber.toString());
                  }
                },
                icon: Icons.call,
              ),
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          Obx(() => Visibility(
                visible: controller.isDriverView,
                child: PrimaryBtn(
                    text: controller.isLoading.value
                        ? "Loading.."
                        : controller.buttonText().tr,
                    isActive: true,
                    onPress: () {
                      controller.statusChange();
                    },
                    isLoading: false,
                    height: 54,
                    width: Get.width),
              )),
          const SizedBox(
            height: 30,
          )
        ],
      ).paddingSymmetric(horizontal: 20),
    );
  }
}

class SmallButton extends StatelessWidget {
  const SmallButton({
    super.key,
    required this.icon,
    required this.onTap,
  });
  final IconData icon;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
            color: darkGreyColor, borderRadius: BorderRadius.circular(10)),
        child: Icon(
          icon,
          color: whiteColor,
        ),
      ),
    );
  }
}
