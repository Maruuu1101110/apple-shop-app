import 'package:flutter/material.dart';

class IphonePage extends StatefulWidget {
  const IphonePage({super.key});

  @override
  State<IphonePage> createState() => _IphonePageState();
}

class _IphonePageState extends State<IphonePage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.network(
        errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),
        "",
      ),
    );
  }
}
