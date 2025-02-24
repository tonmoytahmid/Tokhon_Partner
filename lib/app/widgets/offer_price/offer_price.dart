import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/widgets/offer_price/offer_price_controller.dart';

class OfferPrice extends StatelessWidget {
  const OfferPrice({
    super.key,
    required this.controller,
    this.price,
  });

  final OfferPriceController controller;
  final double? price;

  @override
  Widget build(BuildContext context) {
    FocusNode node = FocusNode();
    var isEditing = false.obs;

    // Only set the text if it's different from the current value
    if (price != null && controller.priceController.text != price.toString()) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.priceController.text = price.toString();
      });
    }

    return Column(
      children: [
        Text(
          "Your Offer",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // -10 button 120$ +10 button
            // GestureDetector(
            //     onTap: () {
            //       // if (controller.offer.value > 10) {
            //       //   controller.offer.value -= 10;
            //       // }
            //     },
            //     child: const Icon(Icons.remove_circle_outline)),
            const SizedBox(
              width: 20,
            ),
            // Obx(() => Text(
            //       "৳ ${controller.offerPrice.value}",
            //       style: Theme.of(context).textTheme.titleLarge,
            //     )),
            Text("৳", style: Theme.of(context).textTheme.titleLarge),
            SizedBox(
                width: 120,
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  focusNode: node,
                  controller: controller.priceController,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                  onChanged: (String text) {
                    final sanitizedValue =
                        text.replaceAll(RegExp(r'[^\d.]'), '');
                    if (sanitizedValue.isNotEmpty &&
                        double.tryParse(sanitizedValue) != null) {
                      controller.offerPrice(double.parse(sanitizedValue));
                    }
                  },
                  onEditingComplete: () {
                    isEditing(false);
                    node.unfocus();
                  },
                  onTap: () {
                    isEditing(true);
                  },
                  decoration: InputDecoration(
                      fillColor: whiteColor,
                      hintText: "Offer Price",
                      hintStyle: Theme.of(context).textTheme.titleLarge,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none),
                )),
            const SizedBox(
              width: 10,
            ),
            Obx(() => GestureDetector(
                onTap: () {
                  // node.focusInDirection(TraversalDirection.up);
                  if (node.hasFocus) {
                    node.unfocus();
                    isEditing(false);
                  } else {
                    node.requestFocus();
                    isEditing(true);
                  }

                  // controller.offer.value += 10;
                },
                child: Icon(isEditing.value
                    ? Icons.done
                    : Icons.mode_edit_outline_sharp))),
          ],
        ),
      ],
    );
  }
}
