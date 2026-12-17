import 'package:flutter/material.dart';

class LightTheme {
  static const Color background = Color(0xFFFFFFFF);

  static const Color secondaryBackground = Color(0xFFFAFAFA);

  static const Color primaryText = Color(0xFF262626);

  static const Color secondaryText = Color(0xFF8E8E8E);

  static const Color border = Color(0xFFDBDBDB);

  static const Color primaryBlue = Color(0xFF0095F6);

  static const Color buttonBlue = Color(0xFF0095F6);

  static const Color iconColor = Color(0xFF262626);

  static const Color surface = Color(0xFFFFFFFF);

  static const Color error = Color(0xFFED4956);

  static const Color disabled = Color(0xFFC7C7C7);
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'Poppins',
      disabledColor: disabled,
      dividerColor: border,
      scaffoldBackgroundColor: background,
      //colors for light theme
      colorScheme: const ColorScheme.light(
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
