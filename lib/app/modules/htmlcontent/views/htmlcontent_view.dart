import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/widgets/back_app_bar.dart';

import '../controllers/htmlcontent_controller.dart';

class HtmlcontentView extends GetView<HtmlcontentController> {
  const HtmlcontentView({super.key});
  @override
  Widget build(BuildContext context) {
    var title = Get.arguments['title'];
    var content = Get.arguments['content'];
    return Scaffold(
        body: SingleChildScrollView(
      child: Column(
        children: [
          BackAppBar(
            title: title,
          ),
          HtmlWidget(content)
        ],
      ).paddingSymmetric(horizontal: 16.0),
    ));
  }
}
