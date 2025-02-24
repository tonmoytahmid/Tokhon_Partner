import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../services/formatdate.dart';
import '../../../widgets/ride_info_card.dart';
import '../controllers/ridelist_controller.dart';

class RidelistView extends GetView<RidelistController> {
  const RidelistView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title with handling for overflow
              Text(
                '${controller.from.length > 15 ? '${controller.from.substring(0, 15)}...' : controller.from} to ${controller.to.length > 15 ? '${controller.to.substring(0, 15)}...' : controller.to}',
                style: Theme.of(context).textTheme.titleMedium,
                overflow: TextOverflow.ellipsis, // Handle overflow
                maxLines: 1, // Ensure it doesn't take more than one line
              ),
              // Formatted date
              Text(
                formatDateTime(controller.rideDate.value),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ).paddingOnly(top: 10),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.rides.isEmpty) {
          return const Center(child: Text('No rides found'));
        }

        return RefreshIndicator(
          onRefresh: controller.refreshRideSharing, // Trigger the refresh
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: controller.rides.length,
            itemBuilder: (context, index) {
              final ride = controller.rides[index];
              return RideInfoCard(
                departureTime: ride.rideTime,
                departureLocation: ride.pickupPoint!.address,
                arrivalTime: '', // Add arrival time if available.
                arrivalLocation: ride.destinationPoint!.address,
                price: 'Tk: ${ride.perSeatPrice}',
                driverName: ride.driver?.name ?? 'Unknown',
                driverpic: ride.driver?.profilePicture ?? '',
                driverRating: ride.driver?.rating ?? 0,
                seat: ride.availableSeats,
                onTap: () {
                  Get.toNamed(Routes.RIDE_DETAILS, arguments: {
                    'isBookingMode': true,
                    'ride': ride,
                    'searchArgs': Get.arguments
                  });
                },
              );
            },
          ),
        );
      }),
    );
  }
}
