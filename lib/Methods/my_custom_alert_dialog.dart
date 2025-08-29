import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void myCustomALertDiaLogMethod(
  BuildContext context, {
  required String text,
  required String titLe,
  required DialogType type,
  void Function()? btnOkOnPress,
  void Function()? btnCanceLOnPress,
  String? btnCanceLText,
  String? btnOkText,
}) {
  AwesomeDialog(
    context: context,
    dialogType: type,
    animType: AnimType.scale,
    btnCancelText: btnCanceLText,
    buttonsTextStyle: GoogleFonts.lumanosimo(
      textStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
      ),
    ),
    btnOkText: btnOkText,
    btnOkOnPress: btnOkOnPress,
    btnCancelOnPress: btnCanceLOnPress,
    title: titLe,
    titleTextStyle: GoogleFonts.lumanosimo(
      textStyle: TextStyle(
        color: type.name == "success" ? Colors.green : Colors.red,
        fontSize: 20,
      ),
    ),
    desc: text,
    descTextStyle: GoogleFonts.lumanosimo(
      textStyle: const TextStyle(
        color: Colors.white,
        fontSize: 15,
      ),
    ),
  ).show();
}
