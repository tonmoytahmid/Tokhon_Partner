import 'package:flutter/material.dart';

import '../Theme/colors.dart';

class SecondaryBtn extends StatelessWidget {
  const SecondaryBtn({
    super.key,
    required this.isActive,
    required this.onPress,
    required this.isLoading,
    required this.height,
    required this.width,
    this.textStyle,
    this.text,
    this.icon,
  });
  final bool isActive;
  final Function() onPress;
  final bool isLoading;
  final double height;
  final double width;
  final TextStyle? textStyle;
  final String? text;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading || !isActive ? null : onPress,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: strokeColor),
          color: isActive ? lightGreyColor : inActivePrimaryColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: isLoading
            ? const CircularProgressIndicator(
                color: whiteColor,
                value: 17,
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Image.asset(
                        icon!,
                        height: 30,
                        width: 30,
                      ),
                    ),
                  Text(
                    text ?? 'Continue',
                    style: textStyle ??
                        Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(color: secondaryColor, fontSize: 16),
                  ),
                ],
              ),
      ),
    );
  }
}
