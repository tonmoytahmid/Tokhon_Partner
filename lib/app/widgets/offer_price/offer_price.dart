import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/modules/home/controllers/driver_home_controller.dart';

class OfferPrice extends StatelessWidget {
  final int index;
  OfferPrice({super.key, required this.index}) {
    // Clear the controller when the widget is created
    final DriverHomeController c = Get.find<DriverHomeController>();
    if (c.priceControllers[index].text.isNotEmpty) {
      c.priceControllers[index].clear();
    }
  }

  final DriverHomeController driverHomeController =
      Get.find<DriverHomeController>();

  @override
  Widget build(BuildContext context) {
    FocusNode node = FocusNode();
    var isEditing = false.obs;

    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Text(
            "Your Offer".tr,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(width: 20),
              Text("৳", style: Theme.of(context).textTheme.titleLarge),
              SizedBox(
                width: 120,
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  focusNode: node,
                  controller: driverHomeController.priceControllers[index],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                  onChanged: (String text) {
                    final sanitizedValue =
                        text.replaceAll(RegExp(r'[^\d.]'), '');
                    if (sanitizedValue.isNotEmpty &&
                        double.tryParse(sanitizedValue) != null) {
                      driverHomeController.priceControllers[index].text =
                          sanitizedValue;
                      driverHomeController.priceControllers.refresh();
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
                    hintText: "Offer Price".tr,
                    hintStyle:
                        TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Obx(() => GestureDetector(
                    onTap: () {
                      if (node.hasFocus) {
                        node.unfocus();
                        isEditing(false);
                      } else {
                        node.requestFocus();
                        isEditing(true);
                      }
                    },
                    child: Icon(
                      isEditing.value
                          ? Icons.done
                          : Icons.mode_edit_outline_sharp,
                    ),
                  )),
            ],
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:ridedriver/app/Theme/colors.dart';
// import 'package:ridedriver/app/modules/home/controllers/driver_home_controller.dart';

// class OfferPrice extends StatelessWidget {
//   final int index;
//   OfferPrice({
//     super.key,
//     required this.index,
//   });
//   final DriverHomeController driverHomeController =
//       Get.find<DriverHomeController>();

//   @override
//   Widget build(BuildContext context) {
//     FocusNode node = FocusNode();
//     var isEditing = false.obs;

//     return Container(
//       width: MediaQuery.of(context).size.width * 0.8,
//     padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Column(
//         children: [
//           Text(
//             "Your Offer".tr,
//             style: Theme.of(context).textTheme.bodyMedium,
//           ),
//           const SizedBox(
//             height: 10,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const SizedBox(
//                 width: 20,
//               ),
//               Text("৳", style: Theme.of(context).textTheme.titleLarge),
//               SizedBox(
//                   width: 120,
//                   child: TextFormField(
//                     keyboardType: TextInputType.number,
//                     focusNode: node,
//                     controller: driverHomeController.priceControllers[index],
//                     textAlign: TextAlign.center,
//                     style: Theme.of(context).textTheme.titleLarge,
//                     onChanged: (String text) {
//                       final sanitizedValue =
//                           text.replaceAll(RegExp(r'[^\d.]'), '');
//                       if (sanitizedValue.isNotEmpty &&
//                           double.tryParse(sanitizedValue) != null) {
//                         driverHomeController.priceControllers[index].text =
//                             sanitizedValue;
//                         driverHomeController.priceControllers.refresh();
//                       }
//                     },
//                     onEditingComplete: () {
//                       isEditing(false);
//                       node.unfocus();
//                     },
//                     onTap: () {
//                       isEditing(true);
//                     },
//                     decoration: InputDecoration(
//                         fillColor: whiteColor,
//                         hintText: "Offer Price",
//                         hintStyle: Theme.of(context).textTheme.titleLarge,
//                         border: InputBorder.none,
//                         enabledBorder: InputBorder.none),
//                   )),
//               const SizedBox(
//                 width: 10,
//               ),
//               Obx(() => GestureDetector(
//                   onTap: () {
//                     if (node.hasFocus) {
//                       node.unfocus();
//                       isEditing(false);
//                     } else {
//                       node.requestFocus();
//                       isEditing(true);
//                     }
//                   },
//                   child: Icon(isEditing.value
//                       ? Icons.done
//                       : Icons.mode_edit_outline_sharp))),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class OfferPrice extends StatefulWidget {
//   const OfferPrice({
//     super.key,
//     required this.offerPrice,
//   });

//   final RxDouble offerPrice;

//   @override
//   State<OfferPrice> createState() => _OfferPriceState();
// }

// class _OfferPriceState extends State<OfferPrice> {
//   late TextEditingController _priceController;
//   final FocusNode _focusNode = FocusNode();
//   final RxBool isEditing = false.obs;

//   @override
//   void initState() {
//     super.initState();
//     _priceController = TextEditingController(
//       text: widget.offerPrice.value.toString(),
//     );

//     ever(widget.offerPrice, (double price) {
//       final priceText = price.toString();
//       if (_priceController.text != priceText) {
//         _priceController.value = TextEditingValue(
//           text: priceText,
//           selection: TextSelection.collapsed(offset: priceText.length),
//         );
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _priceController.dispose();
//     _focusNode.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           "Your Offer",
//           style: Theme.of(context).textTheme.bodyMedium,
//         ),
//         const SizedBox(height: 10),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const SizedBox(width: 20),
//             Text("৳", style: Theme.of(context).textTheme.titleLarge),
//             SizedBox(
//               width: 120,
//               child: TextFormField(
//                 keyboardType: TextInputType.number,
//                 focusNode: _focusNode,
//                 controller: _priceController,
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.titleLarge,
//                 onChanged: (String text) {
//                   final sanitizedValue = text.replaceAll(RegExp(r'[^\d.]'), '');
//                   if (sanitizedValue.isNotEmpty &&
//                       double.tryParse(sanitizedValue) != null) {
//                     widget.offerPrice.value = double.parse(sanitizedValue);
//                   }
//                 },
//                 onEditingComplete: () {
//                   isEditing(false);
//                   _focusNode.unfocus();
//                 },
//                 onTap: () {
//                   isEditing(true);
//                 },
//                 decoration: InputDecoration(
//                   fillColor: Colors.white,
//                   hintText: "Offer Price",
//                   hintStyle: Theme.of(context).textTheme.titleLarge,
//                   border: InputBorder.none,
//                   enabledBorder: InputBorder.none,
//                 ),
//               ),
//             ),
//             const SizedBox(width: 10),
//             Obx(() => GestureDetector(
//                   onTap: () {
//                     if (_focusNode.hasFocus) {
//                       _focusNode.unfocus();
//                       isEditing(false);
//                     } else {
//                       _focusNode.requestFocus();
//                       isEditing(true);
//                     }
//                   },
//                   child: Icon(isEditing.value
//                       ? Icons.done
//                       : Icons.mode_edit_outline_sharp),
//                 )),
//           ],
//         ),
//       ],
//     );
//   }
// }
