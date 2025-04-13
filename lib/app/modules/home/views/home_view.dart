import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/modules/myaccount/views/myaccount_view.dart';
import 'package:ridedriver/app/modules/myride/views/myride_view.dart';
import 'package:upgrader/upgrader.dart';
import '../controllers/home_controller.dart';
import 'pages/driver_homepage.dart';
import 'widgets/online_offline_button.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    List<Widget> driverPages = [
      const MyaccountView(),
      const DriverHomePage(),
      const MyrideView(),
    ];
    final NotchBottomBarController bottomBarController =
        NotchBottomBarController(index: 1);
    return Obx(() => UpgradeAlert(
          upgrader: controller.upgrader,
          child: Scaffold(
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(90),
                child: AppBar(
                  //  centerTitle: true,
                  title: controller.currentIndex.value == 1
                      ? const OnlineOfflinePage()
                      : Text(
                          'Tokhon',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),

                  actions: [
                    Container(
                      // margin: const EdgeInsets.only(top: 10),
                      height: 48, width: 48,
                      //  margin: const EdgeInsets.fromLTRB(0, 24, 16, 18),
                      decoration: BoxDecoration(
                        color: lightGreyColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      //  padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                      child: const SizedBox(
                        width: 24,
                        height: 24,
                        child: Icon(
                          Icons.notifications_none_outlined,
                        ),
                      ),
                    ).paddingOnly(
                      right: 16,
                    ),
                  ],
                ).paddingOnly(
                  top: 10,
                ),
              ),
              bottomNavigationBar: AnimatedNotchBottomBar(
                notchBottomBarController: bottomBarController,
                color: primaryColor,
                showLabel: true,
                textOverflow: TextOverflow.visible,
                maxLine: 1,
                shadowElevation: 5,
                kBottomRadius: 28.0,
                notchColor: primaryColor,
                removeMargins: false,
                bottomBarWidth: 500,
                showShadow: false,
                durationInMilliSeconds: 300,
                itemLabelStyle:
                    const TextStyle(fontSize: 10, color: whiteColor),
                elevation: 1,
                bottomBarItems: [
                  BottomBarItem(
                    inActiveItem: Icon(
                      Icons.person,
                      color: whiteColor,
                    ),
                    activeItem: Icon(
                      Icons.person,
                      color: whiteColor,
                    ),
                    //itemLabel: 'Profile',
                    itemLabelWidget: Text('Profile'.tr,
                        style:
                            const TextStyle(color: whiteColor, fontSize: 10)),
                  ),
                  BottomBarItem(
                    inActiveItem: Icon(Icons.home, color: whiteColor),
                    activeItem: Icon(
                      Icons.home,
                      color: Colors.white,
                    ),
                    //itemLabel: 'Home',
                    itemLabelWidget: Text('Home'.tr,
                        style:
                            const TextStyle(color: whiteColor, fontSize: 10)),
                  ),
                  BottomBarItem(
                    inActiveItem: Icon(
                      Icons.list,
                      color: whiteColor,
                    ),
                    activeItem: Icon(
                      Icons.list,
                      color: whiteColor,
                    ),
                    //itemLabel: 'Rides',
                    itemLabelWidget: Text('Rides'.tr,
                        style:
                            const TextStyle(color: whiteColor, fontSize: 10)),
                  ),
                ],
                onTap: (index) {
                  controller.currentIndex.value = index;
                  bottomBarController.index = index;
                  bottomBarController.jumpTo(index);
                },
                kIconSize: 24.0,
              ),
              body: Obx(() => IndexedStack(
                  index: controller.currentIndex.value,
                  children: driverPages))),
        ));
  }
}
