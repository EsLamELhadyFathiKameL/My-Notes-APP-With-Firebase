import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:my_notes_app/Methods/my_custom_get_token.dart';
import 'package:my_notes_app/Methods/my_custom_request_permissions.dart';
import 'package:my_notes_app/Methods/my_custom_set_up_interacted_message.dart';
import 'package:my_notes_app/Screens/my_interacted_notifications_view.dart';
import 'package:my_notes_app/Screens/my_login_view.dart';
import 'package:my_notes_app/Screens/my_notes_categories_view.dart';
import 'package:my_notes_app/Screens/my_notifications_view.dart';
import 'package:my_notes_app/Screens/my_register_view.dart';
import 'package:my_notes_app/Screens/my_splash_view.dart';
import 'package:my_notes_app/firebase_options.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  log(
    "==================== On Background Messages ====================",
  );
  log(
    "My Message ID: ${message.messageId}",
  );
  log(
    "My Message TitLe: ${message.notification!.title}",
  );
  log(
    "My Message Body: ${message.notification!.body}",
  );
  log(
    "My Message Data: ${message.data}",
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  myCustomGetTokenMethod();
  myCustomRequestPermissionsMethod();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(
    const MyNotesAPP(),
  );
}

class MyNotesAPP extends StatefulWidget {
  const MyNotesAPP({
    super.key,
  });

  @override
  State<MyNotesAPP> createState() => _MyNotesAPPState();
}

class _MyNotesAPPState extends State<MyNotesAPP> {
  @override
  void initState() {
    super.initState();
    myCustomSetUpInteractedMessageMethod(context);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      routes: {
        "MySpLashView": (context) => const MySpLashView(),
        "MyLoginView": (context) => const MyLoginView(),
        "MyRegisterView": (context) => const MyRegisterView(),
        "MyNotesCategoriesView": (context) => const MyNotesCategoriesView(),
        "MyNotificationsView": (context) => const MyNotificationsView(),
        "MyInteractedNotificationsView": (context) =>
            const MyInteractedNotificationsView(),
      },
      initialRoute: "MySpLashView",
    );
  }
}
