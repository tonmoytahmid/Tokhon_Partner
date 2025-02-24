import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../Theme/colors.dart';
import 'bottom_scroll_bar.dart';

class MyDraggableSheet extends StatefulWidget {
  final Widget child;
  final double initialChildSize;
  const MyDraggableSheet(
      {super.key, required this.child, required this.initialChildSize});

  @override
  State<MyDraggableSheet> createState() => _MyDraggableSheetState();
}

class _MyDraggableSheetState extends State<MyDraggableSheet> {
  final sheet = GlobalKey();
  final controller = DraggableScrollableController();

  @override
  void initState() {
    super.initState();
    controller.addListener(onChanged);
  }

  void onChanged() {
    final currentSize = controller.size;
    if (currentSize <= 0.05) collapse();
  }

  void collapse() => animateSheet(getSheet.snapSizes!.first);

  void anchor() => animateSheet(getSheet.snapSizes!.last);

  void expand() => animateSheet(getSheet.maxChildSize);

  void hide() => animateSheet(getSheet.minChildSize);

  void animateSheet(double size) {
    controller.animateTo(
      size,
      duration: const Duration(milliseconds: 50),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  DraggableScrollableSheet get getSheet =>
      (sheet.currentWidget as DraggableScrollableSheet);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return DraggableScrollableSheet(
        key: sheet,
        initialChildSize: widget.initialChildSize,
        maxChildSize: 1.0,
        minChildSize: 0,
        expand: true,
        snap: true,
        snapSizes: [
          60 / constraints.maxHeight,
          0.7,
        ],
        controller: controller,
        builder: (BuildContext context, ScrollController scrollController) {
          var position = 340.0.obs;
          controller.addListener(() {
            position.value = (controller.pixels);
          });
          return DecoratedBox(
            decoration: const BoxDecoration(
              color: whiteColor,
              boxShadow: [
                BoxShadow(
                  color: lightGreyColor,
                  blurRadius: 10,
                  spreadRadius: 1,
                  offset: Offset(0, 1),
                ),
              ],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(22),
                topRight: Radius.circular(22),
              ),
            ),
            child: CustomScrollView(
              controller: scrollController,
              slivers: [
                Obx(() => position.value < Get.height * 0.4
                    ? topButtonIndicator(false)
                    : topButtonIndicator(true)),
                SliverToBoxAdapter(
                  child: widget.child,
                ),
              ],
            ),
          );
        },
      );
    });
  }
}
