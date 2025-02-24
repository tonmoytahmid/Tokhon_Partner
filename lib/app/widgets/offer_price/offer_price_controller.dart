import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class OfferPriceController {
  RxDouble get offerPrice;
  TextEditingController get priceController;
}
