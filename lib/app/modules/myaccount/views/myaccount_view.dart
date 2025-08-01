import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/global_controller.dart';
import 'package:ridedriver/app/widgets/alert_dialog.dart';
import 'package:ridedriver/const/const.dart';
import 'package:ridedriver/services/localization_services.dart';

import '../../../routes/app_pages.dart';
import '../controllers/myaccount_controller.dart';

class MyaccountView extends GetView<MyaccountController> {
  const MyaccountView({super.key});
  @override
  Widget build(BuildContext context) {
    final GlobalController globalController = Get.find<GlobalController>();

    return SingleChildScrollView(
      child: Column(
        children: [
          GestureDetector(
              onTap: () async {
                Get.toNamed(Routes.EDITPROFILE, arguments: {
                  "user": globalController.user,
                  "authenticateBy": "phone"
                });
              },
              child: _buildProfileSection()),

          _buildListTile(Icons.account_balance_wallet, 'Wallet', () {
            Get.toNamed(Routes.WALLET);
          }),
          _buildListTile(Icons.fire_truck_outlined, 'My Vehicles', () {
            Get.toNamed(Routes.MYVEHICLE);
          }),
          // _buildListTile(Icons.payment, 'Support', () {
          //   // Handle payment method
          // }),
          _buildListTile(Icons.security, 'Safety Tips', () {
            Get.toNamed(Routes.HTMLCONTENT, arguments: {
              'title': 'Safety Tips',
              'content': AppConst.safetyTips
            });
          }),
          _buildListTile(Icons.language_outlined, 'Change Language'.tr, () {
            LocalizationService localizationService = LocalizationService();
            if (Get.locale == const Locale('en', 'US')) {
              localizationService.changeLocale('bn');
            } else {
              localizationService.changeLocale('en');
            }
            // Get.toNamed(Routes.HTMLCONTENT, arguments: {
            //   'title': 'Safety Tips',
            //   'content': AppConst.safetyTips
            // });
          }),
          _buildListTile(Icons.privacy_tip, 'Privacy Policy', () {
            Get.toNamed(Routes.HTMLCONTENT, arguments: {
              'title': 'Privacy Policy',
              'content': AppConst.privacyPolicy
            });
          }),
          _buildListTile(Icons.article, 'Terms & Conditions', () {
            Get.toNamed(Routes.HTMLCONTENT, arguments: {
              'title': 'Terms & Conditions',
              'content': AppConst.termsOfService
            });
          }),
           _buildListTile(Icons.call, 'Support'.tr, () {
            Get.toNamed(Routes.HTMLCONTENT, arguments: {
              'title': 'Support'.tr,
              'content': 'about_us_html'.tr,
            });
          }),
          _buildListTile(Icons.logout, 'Logout', () {
            globalController.logOut();
          }),
          _buildListTile(Icons.delete_forever, 'Delete Account', () async {
            // Handle delete account

            showDialog(
                context: context,
                builder: (context) {
                  return customalertDialog(context, "Delete Account",
                      "Are you sure you want to delete your account?",
                      () async {
                    await globalController.deleteAccount();
                  });
                });
          }),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    GlobalController globalController = Get.find<GlobalController>();
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
                globalController.user.profilePicture ??
                    AppConst.profilePic), // Add your profile image asset
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                globalController.user.name ?? 'John Doe',
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                globalController.user.phoneNumber ??
                    globalController.user.email ??
                    "No phone number or email",
                style: const TextStyle(color: greyColor),
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, color: greyColor),
        ],
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title.tr),
      trailing: const Icon(Icons.arrow_forward_ios, color: greyColor, size: 16),
      onTap: onTap,
    );
  }
}
