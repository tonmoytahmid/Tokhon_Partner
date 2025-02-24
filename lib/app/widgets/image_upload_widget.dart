import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/addvehicle/controllers/addvehicle_controller.dart';

Widget buildImageUploadSection(String label, RxString image, String imageType,
    AddvehicleController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 8),
      Obx(() => GestureDetector(
            onTap: () => controller.pickImage(imageType),
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                  image: image.value.isEmpty
                      ? null
                      : DecorationImage(image: NetworkImage(image.value)),
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(10)),
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  image.value.isEmpty
                      ? const Icon(Icons.file_upload_outlined,
                          weight: 0.5, size: 100, color: Colors.green)
                      : const SizedBox(),
                  const SizedBox(width: 16),
                  Text(label)
                ],
              ),
            ),
          )),
    ],
  );
}
