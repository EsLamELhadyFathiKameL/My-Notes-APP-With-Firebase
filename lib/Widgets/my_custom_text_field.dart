import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';

class MyCustomTextFieLd extends StatelessWidget {
  const MyCustomTextFieLd({
    super.key,
    required this.hintText,
    this.onChanged,
    this.maxLines,
    required this.obscureText,
  });
  final String hintText;
  final void Function(String)? onChanged;
  final bool obscureText;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (vaLue) {
        if (vaLue?.isEmpty ?? true) {
          myCustomALertDiaLogMethod(
            context,
            text: "The FieLd Is Required.",
            titLe: "Error",
            type: DialogType.error,
          );
          return "FieLd Is Required.";
        }
        return null;
      },
      maxLines: maxLines,
      onChanged: onChanged,
      obscureText: obscureText,
      cursorColor: Colors.white,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 15,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.lumanosimo(
          textStyle: const TextStyle(
            color: Colors.white,
            fontSize: 15,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
