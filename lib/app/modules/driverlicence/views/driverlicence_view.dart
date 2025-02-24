//import 'package:cool_stepper_reloaded/cool_stepper_reloaded.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/widgets/primary_btn.dart';
import '../../../widgets/back_app_bar.dart';
import '../../../widgets/image_upload_widget.dart';
import '../../addvehicle/controllers/addvehicle_controller.dart';

driverLicenseView() {
  AddvehicleController controller = Get.find<AddvehicleController>();
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        height: 16,
      ),
      const Text(
        'Vehicle license Number',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      SizedBox(
        height: 16,
      ),
      SizedBox(
        width: Get.width,
        child: TextField(
          onChanged: (value) => controller.licenseNumber.value = value,
          decoration: const InputDecoration(
            labelText: 'Driver License Number',
            border: OutlineInputBorder(),
          ),
        ),
      ),
      const SizedBox(height: 16),
      buildImageUploadSection('Driving Licence Image',
          controller.drivingLicenceImg, 'drivingLicenceImg', controller),
      const SizedBox(height: 16),
      buildImageUploadSection('Vehicle Paper Image', controller.vehiclePaperImg,
          'vehiclePaperImg', controller),
      const SizedBox(height: 16),
      // buildImageUploadSection('Vehicle Pic with Number Plate',
      //     controller.vehiclePicFront, 'vehiclePicFront', controller),
      const SizedBox(height: 16),
      PrimaryBtn(
          text: "Submit",
          isActive: true,
          onPress: () {
            controller.createVehicle();
          },
          isLoading: false,
          height: 54,
          width: Get.width),
      SizedBox(
        height: 24,
      )
    ],
  );

  // CoolStep(
  //   title: "Document",
  //   content: SingleChildScrollView(
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         const BackAppBar(title: 'Vehicle Documents'),
  //         SizedBox(
  //           width: Get.width,
  //           child: TextField(
  //             onChanged: (value) => controller.licenseNumber.value = value,
  //             decoration: const InputDecoration(
  //               labelText: 'Driver License Number',
  //               border: OutlineInputBorder(),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 16),
  //         buildImageUploadSection('Driving Licence Image',
  //             controller.drivingLicenceImg, 'drivingLicenceImg', controller),
  //         const SizedBox(height: 16),
  //         buildImageUploadSection('Vehicle Paper Image',
  //             controller.vehiclePaperImg, 'vehiclePaperImg', controller),
  //         const SizedBox(height: 16),
  //         buildImageUploadSection('Vehicle Pic with Number Plate',
  //             controller.vehiclePicFront, 'vehiclePicFront', controller),
  //         const SizedBox(height: 16),
  //       ],
  //     ).paddingSymmetric(
  //       horizontal: 16,
  //     ),
  //   ),
  //   validation: () {
  //     if (controller.validateFields()) {
  //       return null;
  //     } else {
  //       return "fill Form Correctly";
  //     }
  //   },
  // );
}
