//import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import 'package:hive_flutter/hive_flutter.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:ridedriver/services/notification_services.dart';
import 'app/Theme/theme.dart';
import 'app/global_controller.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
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
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Application",
      initialRoute: Routes.SPLASHSCREEN,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      theme: lightThemeData(context),
      builder: EasyLoading.init(),
    );
  }
}

Future<void> backgroundMessageHandler(RemoteMessage message) async {
  // This is a background message handler.
  print('Handling a background message: ${message.messageId}');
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
    print('Message received: ${message.notification?.title}');
    // Show notification
    notificationservices.showNotification(message);
  });

  // Handle notification taps
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print('Notification clicked: ${message.notification?.title}');
    //  Navigate to a specific screen or handle the click
  });
}
