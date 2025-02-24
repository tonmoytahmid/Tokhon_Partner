import 'package:cool_stepper_reloaded/cool_stepper_reloaded.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';

import '../../driverlicence/views/driverlicence_view.dart';
import '../../vehicleinfo/views/vehicleinfo_view.dart';
import '../controllers/addvehicle_controller.dart';

class AddvehicleView extends GetView<AddvehicleController> {
  const AddvehicleView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Column(
        children: [const VehicleinfoView(), driverLicenseView()],
      ).paddingSymmetric(horizontal: 16),
    ));

    //      CoolStepper(
    //   hasRoundedCorner: false,
    //   isHeaderEnabled: false,
    //   showErrorSnackbar: true,
    //   onCompleted: () {
    //     debugPrint('Steps completed!');
    //     controller.createVehicle();
    //   },
    //   config: CoolStepperConfig(
    //     backButton: TextButton(
    //         onPressed: () {},
    //         child: Text(
    //           "Previous",
    //           style: Theme.of(context).textTheme.bodyLarge,
    //         )),
    //     nextButton: TextButton(
    //         onPressed: () {},
    //         child: Text(
    //           "Next",
    //           style: Theme.of(context).textTheme.titleMedium,
    //         )),
    //     finishButton: TextButton(
    //         onPressed: () {},
    //         child: Text(
    //           "Submit",
    //           style: Theme.of(context).textTheme.titleMedium,
    //         )),
    //   ),
    //   steps: [
    //     CoolStep(
    //         title: "Vehicle Info",
    //         content: Container(
    //             color: whiteColor,
    //             height: Get.height,
    //             child: const VehicleinfoView())),
    //     driverLicenseView()
    //   ],
    // ).paddingOnly(bottom: 16));
  }
}
