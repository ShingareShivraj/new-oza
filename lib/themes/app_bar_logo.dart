import 'package:flutter/material.dart';

class LogoContainer extends StatelessWidget {
  const LogoContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80, // Fixed width
      padding: const EdgeInsets.only(top: 8, bottom: 8), // Fixed padding
      decoration: BoxDecoration(
        color: Colors.white, // Fixed background color
        borderRadius: BorderRadius.circular(12), // Fixed border radius
        border: Border.all(
          color: Colors.white, // Fixed border color
          width: 2, // Fixed border width
        ),
      ),
      child: Image.asset(
        "assets/images/appbar_logo.png",
        scale: 8, // Fixed image scale
        alignment: Alignment.center, // Fixed alignment
      ),
    );
  }
}
