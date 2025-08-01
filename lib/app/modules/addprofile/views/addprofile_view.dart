import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/model/user_model.dart';
import 'package:ridedriver/app/modules/addprofile/controllers/addprofile_controller.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';
import 'package:ridedriver/app/widgets/custom_text_field.dart';

import '../../../Theme/colors.dart';
import '../../../widgets/primary_btn.dart';


class AddprofileView extends GetView<AddprofileController> {
  const AddprofileView({super.key});
  @override
  Widget build(BuildContext context) {
    UserModel user = Get.arguments["user"];
    var authenticateBy = Get.arguments["authenticateBy"];
    controller.setUser(user);

    return Scaffold(
      body:
          //add profile picture, name, email, address, phone number, nid upload and a save button

          //profile picture
          SingleChildScrollView(
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackAppBar(),
              // GestureDetector(
              //   onTap: () {
              //     controller.uploadPic("profile");
              //   },
              //   child: Container(
              //     width: Get.width,
              //     alignment: Alignment.center,
              //     child: Obx(() => Stack(
              //           children: [
              //             CircleAvatar(
              //                 backgroundColor: lightGreyColor,
              //                 radius: 58,
              //                 backgroundImage: controller.profilePic.isNotEmpty
              //                     ? NetworkImage(controller.profilePic.value)
              //                     : null,
              //                 child: const Icon(
              //                   Icons.add_a_photo,
              //                   color: primaryColor,
              //                 )),
              //             Positioned(
              //                 left: 0,
              //                 right: 0,
              //                 bottom: 10,
              //                 child: Center(
              //                   child: FittedBox(
              //                     child: Text(
              //                       "Pick Picture".tr,
              //                       style: const TextStyle(
              //                           fontSize: 16,
              //                           fontWeight: FontWeight.w600),
              //                     ),
              //                   ),
              //                 ))
              //           ],
              //         )),
              //   ),
              // ),
              const SizedBox(
                height: 36,
              ),
              CustomTextField(
                text: "Name".tr,
                textController: controller.nameController,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                text: "Email".tr,
                textController: controller.emailController,
                readOnly: authenticateBy == "email" ? true : false,
              ),
              const SizedBox(
                height: 20,
              ),
              // CustomTextField(
              //     text: "Address".tr,
              //     textController: controller.addressController),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                text: "Phone Number".tr,
                textController: controller.phoneController,
                readOnly: authenticateBy == "phone" ? true : false,
              ),
              const SizedBox(
                height: 20,
              ),

              // upload nid photo
              // Obx(() => GestureDetector(
              //       onTap: () {
              //         controller.uploadPic("nid");
              //       },
              //       child: Container(
              //         height: 150,
              //         width: Get.width,
              //         decoration: BoxDecoration(
              //             image: controller.nidPhoto.isNotEmpty
              //                 ? DecorationImage(
              //                     image:
              //                         NetworkImage(controller.nidPhoto.value),
              //                     fit: BoxFit.cover)
              //                 : null,
              //             color: lightGreyColor,
              //             borderRadius: BorderRadius.circular(10)),
              //         child: Column(
              //           mainAxisAlignment: MainAxisAlignment.center,
              //           children: [
              //             Icon(
              //               Icons.add_a_photo,
              //               color: primaryColor,
              //             ),
              //             Text("Upload nid photo".tr)
              //           ],
              //         ),
              //       ),
              //     )),
              //   NidFrontBack(),
              // const SizedBox(
              //   height: 20,
              // ),
              //gender dropdown

              DropdownButtonFormField<String>(
                value: controller.selectedGender,
                hint: Text('Select Gender'.tr),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onChanged: (String? newValue) {
                  controller.selectedGender = newValue;
                },
                items: <String>['Male', 'Female', 'Customer']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value.tr),
                  );
                }).toList(),
              ),
              const SizedBox(
                height: 20,
              ),
              PrimaryBtn(
                  isActive: true,
                  onPress: () {
                    controller.updateUser();
                  },
                  isLoading: controller.isLoading.value,
                  height: 54,
                  width: Get.width)
            ],
          ).paddingSymmetric(horizontal: 16, vertical: 10),
        ),
      ),
    );
  }
}

class NidFrontBack extends StatelessWidget {
  const NidFrontBack({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 100,
            decoration: BoxDecoration(
                color: lightGreyColor, borderRadius: BorderRadius.circular(10)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_a_photo,
                  color: primaryColor,
                ),
                Text("NID Front Side".tr)
              ],
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Container(
            height: 100,
            decoration: BoxDecoration(
                color: lightGreyColor, borderRadius: BorderRadius.circular(10)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_a_photo,
                  color: primaryColor,
                ),
                Text("NID Back Side".tr)
              ],
            ),
          ),
        ),
      ],
    );
  }
}
