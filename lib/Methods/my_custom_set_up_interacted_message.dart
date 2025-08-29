import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

Future<void> myCustomSetUpInteractedMessageMethod(BuildContext context) async {
  // 1️⃣ When Ths APP Is Opened From The Terminated State.
  RemoteMessage? initiaLMessage =
      await FirebaseMessaging.instance.getInitialMessage();

  if (initiaLMessage != null && initiaLMessage.notification != null) {
    if (!context.mounted) return;
    Navigator.pushNamed(
      context,
      "MyInteractedNotificationsView",
      arguments: initiaLMessage,
    );
  }
  // 2️⃣ When Ths APP Is Opened From The Background State.
  FirebaseMessaging.onMessageOpenedApp.listen(
    (RemoteMessage message) {
      if (!context.mounted) return;
      Navigator.pushNamed(
        context,
        "MyInteractedNotificationsView",
        arguments: message,
      );
    },
  );
}
