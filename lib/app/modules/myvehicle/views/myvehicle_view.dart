import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/model/drivervehicles.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../global_controller.dart';
import '../../../routes/app_pages.dart';
import '../../../widgets/back_app_bar.dart';
import '../controllers/myvehicle_controller.dart';

class MyvehicleView extends GetView<MyvehicleController> {
  const MyvehicleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        onPressed: () async {
          // Navigate to ADDVEHICLE screen and expect a Vehicle? type result
          var vehicle = await Get.toNamed(Routes.ADDVEHICLE);
          debugPrint("vehicle is $vehicle");
          if (vehicle != null) {
            controller.vehicles.add(vehicle);
            Get.find<GlobalController>().myVehicles.add(vehicle);
          }
        },
        child: const Icon(
          Icons.add,
          color: whiteColor,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const BackAppBar(
              title: "My Vehicles",
            ).paddingSymmetric(horizontal: 16, vertical: 10),

            //no vehicles
            Obx(() {
              if (controller.vehicles.isEmpty && !controller.isLoading.value) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("No Vehicles"),
                    ],
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            }),
            Obx(() {
              return Skeletonizer(
                enabled: controller.isLoading.value,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: controller.isLoading.value
                      ? 4
                      : controller.vehicles.length,
                  itemBuilder: (context, index) {
                    if (controller.isLoading.value) {
                      // Show placeholder content while loading
                      return ListTile(
                        title: const Text("La-43-54"),
                        subtitle: const Text("status: Pending"),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.network(
                            "https://img.freepik.com/free-photo/bright-yellow-truck-with-red-trailer-side-it_1340-32505.jpg?size=626&ext=jpg&ga=GA1.1.2008272138.1724025600&semt=ais_hybrid",
                            height: 50,
                            width: 50,
                            fit: BoxFit.fill,
                          ),
                        ),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.edit),
                        ),
                      );
                    } else {
                      DriverVehicle vehicle = controller.vehicles[index];
                      return ListTile(
                        title: Text(vehicle.vehicleDetails.number),
                        subtitle: Text("status: ${vehicle.status}"),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.network(
                            vehicle.image,
                            height: 50,
                            width: 50,
                            fit: BoxFit.fill,
                          ),
                        ),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.edit),
                        ),
                      );
                    }
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
