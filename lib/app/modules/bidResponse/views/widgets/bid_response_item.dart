import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/modules/bidResponse/controllers/bid_response_controller.dart';

import '../../../../Theme/colors.dart';

class BidRequestItem extends StatelessWidget {
  const BidRequestItem({
    super.key,
    required this.name,
    required this.carModel,
    required this.fare,
    required this.profilePic,
    required this.index,
  });
  final String name;
  final String carModel;
  final String fare;
  final String profilePic;
  final int index;

  @override
  Widget build(BuildContext context) {
    final BidResponseController controller = Get.find<BidResponseController>();
    //add a accept button
    return Obx(() => ListTile(
          // ignore: deprecated_member_use
          selectedTileColor: primaryColor.withOpacity(0.1),

          selected: controller.selectedIndex.value == index ? true : false,
          leading: CircleAvatar(
            backgroundImage: NetworkImage(
              profilePic,
            ),
          ),
          title: Text(
            name,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          //fare
          subtitle: Text(
            // car model
            carModel,

            style: Theme.of(context).textTheme.bodyMedium,
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                height: 20,
                width: 20,
                child: Checkbox(
                  checkColor: primaryColor,
                  fillColor: WidgetStateProperty.all(whiteColor),
                  value: controller.selectedIndex.value == index ? true : false,
                  onChanged: (value) {
                    controller.selectedIndex.value = index;
                  },
                ),
              ),

              Text(
                "৳ $fare",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              // PrimaryBtn(
              //         textStyle: Theme.of(context)
              //             .textTheme
              //             .titleSmall!
              //             .copyWith(color: whiteColor),
              //         isActive: true,
              //         onPress: () {
              //           Get.toNamed(Routes.RIDE_DETAILS, arguments: true);
              //         },
              //         isLoading: false,
              //         height: 35,
              //         width: 80)
              //     .paddingOnly(left: Get.width * 0.02),
            ],
          ),
        ));
  }
}
