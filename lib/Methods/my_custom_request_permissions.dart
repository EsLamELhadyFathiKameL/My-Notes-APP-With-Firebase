import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';

void myCustomRequestPermissionsMethod() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  log(
    "User Granted Permission: ${settings.authorizationStatus}",
  );
}
