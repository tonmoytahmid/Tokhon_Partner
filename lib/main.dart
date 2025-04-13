//import 'package:firebase_core/firebase_core.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import 'package:hive_flutter/hive_flutter.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:ridedriver/services/localization_services.dart';
import 'package:ridedriver/services/notification_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/Theme/theme.dart';
import 'app/global_controller.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  final prefs = await SharedPreferences.getInstance();
  final savedLocale = prefs.getString('locale') ?? 'bn_BD';
  Map<Permission, PermissionStatus> statuses = await <Permission>[
    Permission.location,
    Permission.notification,
  ].request();
  if (statuses[Permission.notification] != PermissionStatus.granted) {
    await Permission.notification.request();
  } else if (statuses[Permission.location] != PermissionStatus.granted) {
    await Permission.location.request();
  }
  FirebaseMessaging.onBackgroundMessage(backgroundMessageHandler);

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  final notificationService = NotificationService();
  notificationService.init();
  setupFirebaseMessaging();
  await Hive.initFlutter();
  await Hive.openBox("driver");
  // Ideal time to initialize
  // await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
  Get.put(GlobalController(), permanent: true);
  runApp(MainApp(
    saveedLocale: _getLocaleFromString(savedLocale),
  ));
}

class MainApp extends StatelessWidget {
  final Locale saveedLocale;
  const MainApp({required this.saveedLocale, super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Application",
      initialRoute: Routes.SPLASHSCREEN,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      theme: lightThemeData(context),
      builder: EasyLoading.init(),
      localizationsDelegates: const [CountryLocalizations.delegate],
      locale: saveedLocale,
      fallbackLocale: LocalizationService.locale,
      translations: LocalizationService(),
    );
  }
}

Future<void> backgroundMessageHandler(RemoteMessage message) async {
  // This is a background message handler.
}

void setupFirebaseMessaging() {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  final notificationservices = NotificationService();
  // For iOS, request permission
  messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  // Handle foreground messages
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    // Show notification
    notificationservices.showNotification(message);
  });

  // Handle notification taps
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    //  Navigate to a specific screen or handle the click
  });
}

Locale _getLocaleFromString(String locale) {
  switch (locale) {
    case 'bn_BD':
      return const Locale('bn', 'BD');
    case 'en_US':
    default:
      return const Locale('en', 'US');
  }
}
