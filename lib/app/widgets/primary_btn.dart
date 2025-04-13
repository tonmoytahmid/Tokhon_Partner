import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Theme/colors.dart';

class PrimaryBtn extends StatelessWidget {
  const PrimaryBtn({
    super.key,
    required this.isActive,
    required this.onPress,
    required this.isLoading,
    required this.height,
    required this.width,
    this.textStyle,
    this.text,
  });
  final bool isActive;
  final Function() onPress;
  final bool isLoading;
  final double height;
  final double width;
  final TextStyle? textStyle;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading || !isActive ? null : onPress,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? primaryColor : inActivePrimaryColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: isLoading
            ? CircularProgressIndicator(
                color: whiteColor,
                value: 17,
              )
            : Text(
                text ?? 'Continue'.tr,
                style: textStyle ??
                    Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(color: whiteColor, fontSize: 16),
              ),
      ),
    );
  }
}
