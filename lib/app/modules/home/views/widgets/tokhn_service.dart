import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../../Theme/colors.dart';
import '../../../../model/services_model.dart';
import '../../controllers/passenger_home_controller_controller.dart';

class TokhnServices extends StatelessWidget {
  const TokhnServices({
    super.key,
  });
  final bool isAshFoundation = true;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PassengerHomeController());

    return Obx(() => controller.isLoading.value
        ? const Center(
            child: CircularProgressIndicator(),
          )
        : Column(
            children: [
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio:
                        controller.services.length % 2 == 0 ? 1.5 : 1,
                    crossAxisCount:
                        controller.services.length % 2 == 0 ? 2 : 3),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.services.length,
                itemBuilder: (context, index) {
                  final Service service = controller.services[index];
                  return _buildServiceItem(context, service.imageUrl,
                      service.name, index, controller.selectedService, () {
                    controller.selectedService.value =
                        index; // Correctly update the value
                    // if (service.vehicles != null && service.vehicles!.isNotEmpty) {
                    //   selectVehicle(context, service.vehicles ?? [], service,
                    //       service.imageUrl, service.type);
                    // } else {
                    //   Get.toNamed(Routes.SEARCH, arguments: {"service": service});
                    // }
                  });
                },
              )
            ],
          ));
  }

  Widget _buildServiceItem(
    BuildContext context,
    String imagePath,
    String title,
    int index,
    RxInt selectedIndex,
    VoidCallback onTap,
  ) {
    return Obx(() => GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color:
                  index == selectedIndex.value ? primaryColor : whiteGreyColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 65,
                  width: 65,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: whiteColor),
                  child: CachedNetworkImage(
                    imageUrl: imagePath,
                    placeholder: (context, url) => LoadingAnimationWidget.beat(
                        color: primaryColor, size: 20),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                    fit: BoxFit.fill,
                  ).paddingAll(5),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: index == selectedIndex.value
                            ? whiteColor
                            : secondaryColor,
                      ),
                ),
              ],
            ),
          ).paddingSymmetric(horizontal: 8),
        ));
  }
}
