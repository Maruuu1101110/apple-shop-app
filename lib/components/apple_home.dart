import 'package:apple_products/screens/home_page.dart';
import 'package:flutter/material.dart';

class AppleHome extends StatelessWidget {
  const AppleHome({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
          pageBuilder: (context, animation, secondaryAnimation) => HomePage(),
        ),
      ),
      child: Icon(Icons.apple_outlined, color: Colors.white, size: 50),
    );
  }
}
