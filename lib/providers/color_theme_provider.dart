import 'package:flutter/material.dart';

class ColorThemeProvider extends ChangeNotifier {
  final List<Color> _themeColors = [
    Color.fromRGBO(199, 217, 224, 1),
    Color.fromRGBO(142, 219, 213, 1),
    Color.fromRGBO(118, 128, 143, 1),
    Color.fromRGBO(229, 211, 209, 1),
  ];

  int _selectedIndex = 0;

  List<Color> get themeColors => _themeColors;

  int get selectedIndex => _selectedIndex;

  Color get currentColor => _themeColors[_selectedIndex];

  void setColorIndex(int index) {
    if (index >= 0 && index < _themeColors.length) {
      _selectedIndex = index;
      notifyListeners();
    }
  }
}
