import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../Theme/colors.dart';

SliverToBoxAdapter topButtonIndicator(bool isExpanded) {
  return SliverToBoxAdapter(
      child: Container(
    decoration: const BoxDecoration(
      color: whiteColor,
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(14),
      ),
      boxShadow: [BoxShadow(color: greyColor, blurRadius: 1)],
    ),
    height: 50,
    child: Center(
        child: isExpanded
            ? Container(
                height: 5.0,
                width: 60,
                decoration: const BoxDecoration(
                  color: greyColor,
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      5,
                    ),
                  ),
                ),
              )
            : SvgPicture.asset("assets/icon/bottomup.svg")),
  ));
}
