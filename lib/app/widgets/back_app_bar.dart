import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';

class BackAppBar extends StatelessWidget {
  final String? title;
  final List<Widget>? actions;
  final Widget? leading;
  final Color backgroundColor;
  final bool centerTitle;

  const BackAppBar({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.backgroundColor = whiteColor,
    this.centerTitle = true,
  }) : preferredSize = const Size.fromHeight(kToolbarHeight);

  final Size preferredSize;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      automaticallyImplyLeading: false,
      leading: leading ??
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Container(
              margin: const EdgeInsets.all(2),
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: lightGreyColor,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.arrow_back_ios,
                  color: primaryColor, size: 20),
            ),
          ),
      title: title != null
          ? Text(
              title!,
              style: Theme.of(context).textTheme.titleMedium,
            )
          : null,
      centerTitle: centerTitle,
      actions: actions,
    ).paddingOnly(bottom: 20);
  }
}
