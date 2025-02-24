import 'package:flutter/material.dart';

class EasyButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final bool on;
  final String text;
  final int animationDuration;
  final double minWidthOfItem;
  final double minHeightOfItem;
  final Color deActiveItemColor;
  final Color activeItemColor;
  final TextStyle activeTextStyle;
  final TextStyle deActiveTextStyle;
  final double activeBorderRadius;
  final double deActiveBorderRadius;

  const EasyButtonWidget(
      {super.key,
      required this.onPressed,
      required this.on,
      required this.text,
      required this.animationDuration,
      required this.minWidthOfItem,
      required this.minHeightOfItem,
      required this.deActiveItemColor,
      required this.activeItemColor,
      required this.activeTextStyle,
      required this.deActiveTextStyle,
      required this.activeBorderRadius,
      required this.deActiveBorderRadius});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: AnimatedContainer(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 10,
          ),
          duration: Duration(milliseconds: animationDuration),
          curve: Curves.fastOutSlowIn,
          decoration: BoxDecoration(
            border: on ? null : Border.all(color: const Color(0xFFEAEBED)),
            color: on ? activeItemColor : deActiveItemColor,
            borderRadius: on
                ? BorderRadius.circular(activeBorderRadius)
                : BorderRadius.circular(deActiveBorderRadius),
          ),
          // constraints: BoxConstraints(minHeight: 30),
          child: Center(
            child: Text(text,
                style: on
                    ? activeTextStyle
                    /*Theme.of(context)
                        .textTheme
                        .subtitle1!
                        .copyWith(color: Colors.white)*/
                    : deActiveTextStyle) /*Theme.of(context).textTheme.subtitle1)*/,
          )),
    );
  }
}
