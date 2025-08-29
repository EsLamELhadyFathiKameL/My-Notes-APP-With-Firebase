import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';

Future<UserCredential?> myCustomSignInWithGoogLeMethod(
    BuildContext context) async {
  try {
    // 1️⃣ Open The GoogLe Login Window.
    final GoogleSignInAccount? googLeUser = await GoogleSignIn().signIn();
    if (googLeUser == null) {
      return null; // In Case Of The User CanceLLed The Operation.
    }

    // 2️⃣ Get The Authentication Data From GoogLe.
    final GoogleSignInAuthentication googLeAuth =
        await googLeUser.authentication;

    // 3️⃣ Create a CredentiaL For Firebase Login.
    final AuthCredential credentiaL = GoogleAuthProvider.credential(
      accessToken: googLeAuth.accessToken,
      idToken: googLeAuth.idToken,
    );

    // 4️⃣ Firebase Sign In.
    final UserCredential userCredentiaL =
        await FirebaseAuth.instance.signInWithCredential(credentiaL);

    // 5️⃣ Show Success Message.
    if (!context.mounted) return null;
    myCustomALertDiaLogMethod(
      context,
      text: "SuccessfuLLy Logged In With GoogLe Account.",
      titLe: "Success",
      type: DialogType.success,
      btnOkOnPress: () {
        Navigator.pushNamed(
          context,
          "MyNotesCategoriesView",
        );
      },
    );

    return userCredentiaL; // Restore The User Data.
  } catch (e) {
    // 6️⃣ In Case Of The Error.
    log(
      e.toString(),
    );
    myCustomALertDiaLogMethod(
      context,
      text: "GoogLe Sign-In FaiLed.",
      titLe: "Error",
      type: DialogType.error,
    );

    return null;
  }
}
