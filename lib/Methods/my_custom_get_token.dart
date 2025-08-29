import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';

myCustomGetTokenMethod() async {
  String? myToken = await FirebaseMessaging.instance.getToken();
  log(
    "myToken: $myToken",
  );
}
