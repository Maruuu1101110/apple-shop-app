import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  final String label;
  final Function() onPress;
  final Color? labelColor;
  final Color? selectedLabelColor;
  final double? labelSize;
  final bool? selected;
  const CustomTextButton({
    super.key,
    required this.label,
    required this.onPress,
    this.labelColor,
    this.labelSize,
    this.selected,
    this.selectedLabelColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPress,
      style: ButtonStyle(
        minimumSize: WidgetStatePropertyAll(Size(80, 20)),
        backgroundColor: selected ?? false
            ? WidgetStatePropertyAll(Colors.white)
            : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: labelSize ?? 18,
          color: selected ?? false
              ? selectedLabelColor ?? Colors.black54
              : labelColor,
        ),
      ),
    );
  }
}
