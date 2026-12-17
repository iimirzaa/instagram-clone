import 'package:flutter/material.dart';

class DarkTheme {
  static const Color background = Color(0xFF000000);

  static const Color secondaryBackground = Color(0xFF121212);

  static const Color primaryText = Color(0xFFF5F5F5);

  static const Color secondaryText = Color(0xFFA8A8A8);

  static const Color border = Color(0xFF363636);

  static const Color primaryBlue = Color(0xFF0095F6);

  static const Color buttonBlue = Color(0xFF0095F6);

  static const Color iconColor = Color(0xFFF5F5F5);

  static const Color surface = Color(0xFF121212);

  static const Color error = Color(0xFFFF3040);

  static const Color disabled = Color(0xFF555555);
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      brightness: Brightness.dark,
      disabledColor: disabled,
      dividerColor: border,
      scaffoldBackgroundColor: background,
      //colors for darktheme theme
      colorScheme: const ColorScheme.dark(
        primary: primaryBlue,
        onPrimary: Colors.white,
        surface: surface,
        onSurface: primaryText,
        surfaceContainerLow: secondaryBackground,
        onSurfaceVariant: secondaryText,
        error: error,
        onError: Colors.white,
        outline: border,
      ),

      // Default Icon Styling
      iconTheme: const IconThemeData(color: iconColor),

      // Default Text Colors
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: primaryText),
        bodyMedium: TextStyle(color: primaryText),
        bodySmall: TextStyle(color: secondaryText),
      ),

      // Default ElevatedButton Styling
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonBlue,
          foregroundColor: Colors.white,
          disabledBackgroundColor: disabled,
          disabledForegroundColor: Colors.white,
        ),
      ),
    );
  }
}
