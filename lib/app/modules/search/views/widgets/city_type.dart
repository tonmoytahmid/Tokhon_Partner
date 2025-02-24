import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';

import '../../controllers/search_controller.dart';

class CityTypeButton extends StatelessWidget {
  const CityTypeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final SearchRideController buttonController =
        Get.find<SearchRideController>();

    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _buildButton('Intercity', false, buttonController),
          const SizedBox(width: 16),
          _buildButton('City to City', true, buttonController),
        ],
      );
    });
  }

  Widget _buildButton(
      String text, bool value, SearchRideController controller) {
    return GestureDetector(
      onTap: () => controller.selectButton(value), // Store `true/false`
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: controller.selectedButton.value == value
              ? primaryColor // Highlight selected button
              : whiteColor, // Default color for unselected
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: primaryColor), // Border for consistency
        ),
        child: Text(
          text,
          style: TextStyle(
            color: controller.selectedButton.value == value
                ? whiteColor // Text color for selected
                : primaryColor, // Text color for unselected
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
