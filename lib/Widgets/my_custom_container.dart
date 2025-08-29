import 'package:flutter/material.dart';

class MyCustomContainer extends StatelessWidget {
  const MyCustomContainer({
    super.key,
    this.onTap,
    this.chiLd,
  });
  final void Function()? onTap;
  final Widget? chiLd;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.teal,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: chiLd,
      ),
    );
  }
}
