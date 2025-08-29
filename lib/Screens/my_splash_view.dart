import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MySpLashView extends StatelessWidget {
  const MySpLashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "Images/Logo.png",
              height: 100,
              width: 100,
            ),
            ElevatedButton(
              onPressed: () {
                FirebaseAuth.instance.currentUser == null
                    ? Navigator.pushNamed(context, "MyLoginView")
                    : Navigator.pushNamed(context, "MyNotesCategoriesView");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                "Get Started",
                style: GoogleFonts.lumanosimo(
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
