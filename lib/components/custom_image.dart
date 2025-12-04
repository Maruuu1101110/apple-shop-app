import 'package:flutter/material.dart';

class Customimage extends StatelessWidget {
  final String image;
  final double? scale;
  const Customimage({super.key, required this.image, this.scale});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      scale: scale ?? 10,
      errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),
    );
  }
}
