import 'dart:ui';

import 'package:get/route_manager.dart';
import 'package:ridedriver/lang/app_bn.dart';
import 'package:ridedriver/lang/app_en.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalizationService extends Translations {
  // Default locale
  static const locale = Locale('en', 'US');
  static final locales = [const Locale('en'), const Locale('bn')];

  // Keys and their translations
  // Translations are separated maps in `lang` file
  @override
  Map<String, Map<String, String>> get keys => {
        'en': enUS,
        "bn": bnBD,
      };

  //Gets locale from language, and updates the locale
  // void changeLocale(String lang) {
  //   Get.updateLocale(Locale(lang));
  // }

  Future<void> changeLocale(String languageCode) async {
    Locale newLocale;
    if (languageCode == 'bn') {
      newLocale = const Locale('bn', 'BD');
    } else {
      newLocale = const Locale('en', 'US');
    }

    Get.updateLocale(newLocale);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', newLocale.toString()); // e.g. "bn_BD"
  }
}
