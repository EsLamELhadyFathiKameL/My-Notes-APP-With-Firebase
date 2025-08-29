import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';

void myCustomForegroundMessagesMethod(BuildContext context) {
  FirebaseMessaging.onMessage.listen(
    (RemoteMessage message) {
      if (message.notification != null) {
        log(
          "==================== On Foreground Messages ====================",
        );

        log(
          "My Message TitLe : ${message.notification!.title}",
        );
        log(
          "My Message Body : ${message.notification!.body}",
        );
        log(
          "My Message Data : ${message.data}",
        );
        if (!context.mounted) return;
        myCustomALertDiaLogMethod(
          context,
          text: message.notification!.body!,
          titLe: message.notification!.title!,
          btnOkOnPress: () {
            Navigator.pushNamed(
              context,
              "MyNotificationsView",
              arguments: message,
            );
          },
          type: DialogType.success,
        );
      } else {
        if (!context.mounted) return;
        myCustomALertDiaLogMethod(
          context,
          text: "The Message Is Empty.",
          titLe: "Error",
          type: DialogType.error,
        );
      }
    },
  );
}
