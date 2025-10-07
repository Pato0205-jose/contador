
import 'package:flutter/material.dart';

class AppButtonStyles {
  static final floatingActionButtonTheme = FloatingActionButtonThemeData(
    backgroundColor: const Color(0xFF0052D4), // Primary color
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(100),
    ),
  );

  static final iconButtonTheme = IconButtonThemeData(
    style: IconButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: const Color(0xFF0052D4), // Primary color
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
