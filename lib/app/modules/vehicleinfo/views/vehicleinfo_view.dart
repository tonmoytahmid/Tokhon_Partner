import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';

import '../../../widgets/back_app_bar.dart';
import '../../addvehicle/controllers/addvehicle_controller.dart';

class VehicleinfoView extends GetView<AddvehicleController> {
  const VehicleinfoView({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BackAppBar(title: 'Vehicle Information'),
        const Text(
          'Vehicle Image',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            controller.pickImage("vehicle");
          },
          child: Obx(() {
            return Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: greyColor),
                borderRadius: BorderRadius.circular(8),
              ),
              child: controller.vehicleImage.value.isEmpty
                  ? const Center(child: Text('Tap to upload image'))
                  : Image.network(
                      controller.vehicleImage.value,
                      fit: BoxFit.cover,
                    ),
            );
          }),
        ),
        const SizedBox(height: 16),
        Obx(() {
          if (controller.isTypesLoading.value) {
            return const CircularProgressIndicator();
          } else if (controller.vehicleTypes.isEmpty) {
            return const Text("No vehicle types available.");
          } else {
            return Container(
              padding: const EdgeInsets.all(10),
              height: 50,
              decoration: BoxDecoration(
                  color: lightGreyColor,
                  // border: Border.all(),
                  borderRadius: BorderRadius.circular(10)),
              child: DropdownButton<String>(
                borderRadius: BorderRadius.circular(10),
                underline: const SizedBox(),
                isExpanded: true,
                elevation: 0,
                value: controller.selectedVehicleTypeId.value.isEmpty
                    ? null
                    : controller.selectedVehicleTypeId.value,
                hint: const Text(
                  "Select a vehicle type",
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 16,
                  ),
                ),
                items: controller.vehicleTypes.map((VehicleType vehicleType) {
                  return DropdownMenuItem<String>(
                    value: vehicleType.id,
                    child: Text(vehicleType.name),
                  );
                }).toList(),
                onChanged: (newValue) {
                  controller.selectVehicleType(newValue!);
                },
              ),
            );
          }
        }),
        const SizedBox(
          height: 16,
        ),
        const Text(
          'Plate Number',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextField(
          onChanged: controller.updatePlateNumber,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Enter vehicle plate number',
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Vehicle Model',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextField(
          onChanged: controller.updateVehicleModel,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Enter vehicle model',
          ),
        ),
        // const SizedBox(height: 16),
        // const Text(
        //   'Vehicle Color',
        //   style: TextStyle(fontWeight: FontWeight.bold),
        // ),
        // const SizedBox(height: 8),
        // TextField(
        //   onChanged: controller.updateColor,
        //   decoration: const InputDecoration(
        //     border: OutlineInputBorder(),
        //     hintText: 'Enter vehicle Color',
        //   ),
        // ),
      ],
    );
  }
}
