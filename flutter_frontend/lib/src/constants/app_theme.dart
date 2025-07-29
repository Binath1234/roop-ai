import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: Colors.blue,
      // Add your custom theme properties here
    );
  }

  // Optional: Add dark theme
  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      // Add your dark theme customizations
    );
  }
}
