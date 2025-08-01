import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/services/upload_image.dart';
import 'package:ridedriver/app/global_controller.dart';
import 'package:ridedriver/app/model/user_model.dart';
import 'package:http/http.dart' as http;

import '../../../../const/api_const.dart';
import '../../../routes/app_pages.dart';

class AddprofileController extends GetxController {
  String? selectedGender;
  var profilePic = "".obs;
  var isLoading = false.obs;
  var nidPhoto = "".obs;
  final formKey = GlobalKey<FormState>();
  GlobalController globalController = Get.find<GlobalController>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  setUser(UserModel user) {
    nameController.text = user.name ?? "";
    emailController.text = user.email ?? "";
    addressController.text = user.address ?? "";
    phoneController.text = user.phoneNumber ?? "";
    nidPhoto.value = user.nidPhoto ?? "";
    profilePic.value = user.profilePicture ?? "";
    selectedGender = user.gender;

    debugPrint(
        "name ${user.name}, email ${user.email}, address ${user.address}, phone ${user.phoneNumber}, nid ${user.nidPhoto}, profilePic ${user.profilePicture}");
  }

  updateUser() async {
    if (formKey.currentState!.validate() &&
        // profilePic.isNotEmpty &&
        // nidPhoto.isNotEmpty &&
        // phoneController.text.isNotEmpty &&
        // emailController.text.isNotEmpty &&
        // addressController.text.isNotEmpty &&
        nameController.text.isNotEmpty &&
        selectedGender != null) {
      //update user info

      isLoading.value = true;
      EasyLoading.show(status: 'loading...');
      try {
        var response =
            await http.post(Uri.parse(ApiConst.baseUrl + ApiConst.profile),
                headers: {
                  "Authorization": "Bearer ${globalController.jwtToken}",
                  "Content-Type": "application/json"
                },
                body: jsonEncode({
                  "user_type": "driver",
                  "gender": selectedGender,
                  "name": nameController.text,
                  "email": emailController.text,
                  "address": addressController.text,
                  "phone_number": phoneController.text,
                  "nid_photo": nidPhoto.value,
                  "profile_picture": profilePic.value
                }));

        if (response.statusCode == 200) {
          var data = jsonDecode(response.body);
          UserModel user = UserModel.fromJson(data['user']);

          await globalController.setUser(user);

          EasyLoading.showSuccess('Profile Updated',
              duration: const Duration(seconds: 2));
          Future.delayed(const Duration(seconds: 1), () {
            Get.offAllNamed(Routes.ADDVEHICLE);
          });
        } else {
          var data = jsonDecode(response.body);
          EasyLoading.showError(data['message']);
        }
      } catch (e) {
        EasyLoading.showError('Failed to update profile');
        debugPrint(e.toString());
      } finally {
        isLoading.value = false;
        EasyLoading.dismiss();
      }
    } else {
      EasyLoading.showError('Please fill all fields');
    }
  }

  uploadPic(String whichpic) async {
    try {
      if (whichpic == "nid") {
        nidPhoto.value = await picknupload() ?? "";
      } else if (whichpic == "profile") {
        profilePic.value = await picknupload() ?? "";
      }

      EasyLoading.showSuccess('Great Success!');
    } catch (e) {
      debugPrint(e.toString());
      EasyLoading.showError('Failed to upload image');
    }
  }

  @override
  dispose() {
    nameController.dispose();
    emailController.dispose();
    addressController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
