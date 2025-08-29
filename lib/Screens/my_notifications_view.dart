import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:my_notes_app/Widgets/my_custom_notification.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';

class MyNotificationsView extends StatelessWidget {
  const MyNotificationsView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final RemoteMessage myNotification =
        ModalRoute.of(context)!.settings.arguments as RemoteMessage;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, "MyNotesCategoriesView");
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: const MyCustomText(
          text: "My Notifications",
          textSize: 20,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.center,
                  child: const MyCustomText(
                    text: "The Notification DetaiLs",
                    textSize: 20,
                  ),
                ),
                const SizedBox(
                  height: 50,
                ),
                const MyCustomText(
                  text: "The TitLe",
                  textSize: 20,
                ),
                const SizedBox(
                  height: 10,
                ),
                MyCustomNotification(
                  myNotification: "${myNotification.notification!.title}",
                ),
                const SizedBox(
                  height: 50,
                ),
                const MyCustomText(
                  text: "The Body",
                  textSize: 20,
                ),
                const SizedBox(
                  height: 10,
                ),
                MyCustomNotification(
                  myNotification: "${myNotification.notification!.body}",
                ),
                const SizedBox(
                  height: 50,
                ),
                const MyCustomText(
                  text: "The Data",
                  textSize: 20,
                ),
                const SizedBox(
                  height: 10,
                ),
                MyCustomNotification(
                  myNotification:
                      "${myNotification.data.isEmpty ? "No Data" : myNotification.data}",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
