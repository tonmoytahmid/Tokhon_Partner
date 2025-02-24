import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/model/services_model.dart';
import 'package:ridedriver/app/modules/home/views/widgets/about_ash.dart';
import 'package:ridedriver/app/modules/home/views/widgets/reffer_a_friend.dart';
import 'package:ridedriver/app/routes/app_pages.dart';

import '../../../../model/service_vehicle_model.dart';
import '../../controllers/passenger_home_controller_controller.dart';

class Services extends StatelessWidget {
  const Services({
    super.key,
  });
  final bool isAshFoundation = false;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PassengerHomeController>();

    return Column(
      children: [
        Obx(() => GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: controller.services.length % 2 == 0 ? 1.5 : 1,
                crossAxisCount: controller.services.length % 2 == 0 ? 2 : 3),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.services.length,
            itemBuilder: (context, index) {
              final Service service = controller.services[index];
              return _buildServiceItem(context, service.imageUrl, service.name,
                  () {
                if (service.vehicles != null && service.vehicles!.isNotEmpty) {
                  selectVehicle(context, service.vehicles ?? [], service,
                      service.imageUrl, service.type);
                } else {
                  Get.toNamed(Routes.SEARCH, arguments: {"service": service});
                }
              });
            })),
        const SizedBox(height: 16),
        isAshFoundation ? const AboutAsh() : const RefferAFriend(),
      ],
    );
  }

  Future<dynamic> selectVehicle(
    BuildContext context,
    List<ServiceVehicle> transportList,
    Service service,
    String image,
    String type,
  ) {
    return Get.bottomSheet(
        SingleChildScrollView(
          child: Container(
            color: whiteColor,
            child: Column(
              children: [
                const SizedBox(height: 16),
                Text(
                  "Select your transport type",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                // 1 ton , 2 ton, 3 ton 5 ton, 20 feet, 40 feet add these option
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: transportList.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Image.network(
                        transportList[index].image,
                        height: 40,
                        width: 40,
                      ),
                      title: Row(
                        children: [
                          Text(transportList[index].vehicleTypeName),
                          // const Spacer(),
                          // Text("${transportList[index].perKm}Tk / KM",
                          //     style: Theme.of(context).textTheme.titleSmall),
                        ],
                      ),
                      subtitle:
                          Text(transportList[index].description.toString()),
                      onTap: () {
                        Get.toNamed(Routes.SEARCH, arguments: {
                          "service": service,
                          "vehicle": transportList[index],
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        isScrollControlled: true);
  }

  Widget _buildServiceItem(BuildContext context, String imagePath, String title,
      VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: lightGreyColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              //TODO:: change to network image
              height: 50,
              width: 50,
              child:
                  //Icon(Icons.menu, size: 60)
                  //  Image.network(
                  //   imagePath,
                  //   fit: BoxFit.fill,
                  // )
                  CachedNetworkImage(
                imageUrl: imagePath,
                placeholder: (context, url) =>
                    LoadingAnimationWidget.beat(color: primaryColor, size: 20),
                errorWidget: (context, url, error) => const Icon(Icons.error),
                fit: BoxFit.fill,
              ),
            ),
            const SizedBox(height: 8), // Space between image and text
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ],
        ),
      ),
    );
  }
}
