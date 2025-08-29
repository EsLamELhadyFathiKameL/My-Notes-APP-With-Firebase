import 'package:flutter/material.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';

class MyCustomNotification extends StatelessWidget {
  const MyCustomNotification({
    super.key,
    required this.myNotification,
  });
  final String myNotification;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.teal,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: MyCustomText(
          maxLines: 5,
          text: myNotification,
          textSize: 15,
        ),
      ),
    );
  }
}
