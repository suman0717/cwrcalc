import 'package:flutter/material.dart';

class AppTheme {
  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF0A0E27);
  static const Color darkSurface = Color(0xFF1A1F3A);
  static const Color darkCard = Color(0xFF252B48);
  static const Color darkPrimary = Color(0xFF5EB533);
  static const Color darkSecondary = Color(0xFF157079);
  static const Color darkAccent = Color(0xFF097445);
  static const Color darkText = Color(0xFFE8E8E8);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);

  // Light Theme Colors
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF0F2F5);
  static const Color lightPrimary = Color(0xFF5EB533);
  static const Color lightSecondary = Color(0xFF157079);
  static const Color lightAccent = Color(0xFF097445);
  static const Color lightText = Color(0xFF1A1F3A);
  static const Color lightTextSecondary = Color(0xFF5A5A5A);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: darkPrimary,
    accentColor: darkSecondary,
    scaffoldBackgroundColor: darkBackground,
    cardColor: darkCard,
    backgroundColor: darkBackground,
    fontFamily: 'Poppins',
    textTheme: TextTheme(
      headline1: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w600,
        color: darkText,
        letterSpacing: -0.5,
      ),
      headline2: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: darkText,
        letterSpacing: -0.5,
      ),
      headline3: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: darkText,
      ),
      headline4: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: darkText,
      ),
      headline5: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: darkText,
      ),
      headline6: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: darkText,
      ),
      bodyText1: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w300,
        color: darkText,
        height: 1.6,
      ),
      bodyText2: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w300,
        color: darkTextSecondary,
        height: 1.5,
      ),
      subtitle1: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: darkText,
      ),
      subtitle2: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: darkTextSecondary,
      ),
      button: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: darkText,
      ),
    ),
    iconTheme: IconThemeData(color: darkText),
    dividerColor: darkTextSecondary.withOpacity(0.2),
  );

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: lightPrimary,
    accentColor: lightSecondary,
    scaffoldBackgroundColor: lightBackground,
    cardColor: lightCard,
    backgroundColor: lightBackground,
    fontFamily: 'Poppins',
    textTheme: TextTheme(
      headline1: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w600,
        color: lightText,
        letterSpacing: -0.5,
      ),
      headline2: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: lightText,
        letterSpacing: -0.5,
      ),
      headline3: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: lightText,
      ),
      headline4: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: lightText,
      ),
      headline5: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: lightText,
      ),
      headline6: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: lightText,
      ),
      bodyText1: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w300,
        color: lightText,
        height: 1.6,
      ),
      bodyText2: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w300,
        color: lightTextSecondary,
        height: 1.5,
      ),
      subtitle1: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: lightText,
      ),
      subtitle2: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: lightTextSecondary,
      ),
      button: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: lightText,
      ),
    ),
    iconTheme: IconThemeData(color: lightText),
    dividerColor: lightTextSecondary.withOpacity(0.2),
  );
}
