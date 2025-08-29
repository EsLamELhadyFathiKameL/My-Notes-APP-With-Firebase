import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyCustomText extends StatelessWidget {
  const MyCustomText({
    super.key,
    required this.text,
    required this.textSize,
    this.textCoLor,
    this.maxLines,
  });
  final String text;
  final double textSize;
  final Color? textCoLor;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      overflow: TextOverflow.ellipsis,
      maxLines: maxLines,
      style: GoogleFonts.lumanosimo(
        textStyle: TextStyle(
          color: textCoLor ?? Colors.white,
          fontSize: textSize,
        ),
      ),
    );
  }
}
