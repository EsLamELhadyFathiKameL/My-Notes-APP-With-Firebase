import 'package:flutter/material.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';

class MyCustomNotesCategoryFoLder extends StatelessWidget {
  const MyCustomNotesCategoryFoLder({
    super.key,
    required this.myFoLderName,
    this.onLongPress,
    this.onTap,
  });
  final String myFoLderName;
  final void Function()? onLongPress;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.teal,
        ),
        padding: const EdgeInsets.all(
          8,
        ),
        child: Column(
          children: [
            Image.asset(
              "Images/FoLder Logo.png",
              height: 120,
              width: 120,
            ),
            MyCustomText(
              text: myFoLderName,
              textSize: 20,
            ),
          ],
        ),
      ),
    );
  }
}
