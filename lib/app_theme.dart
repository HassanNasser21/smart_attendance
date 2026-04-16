import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xff6C5CE7);
  static const Color backgroundColor = Color(0xffF8F9FD);
  static const Color black = Color(0xff2D3436);
  static const Color grey = Color(0xff636E72);
  static const Color lightGrey = Color(0xffA1A8AA);
  static const Color white = Color(0xffFFFFFF);
  static const Color green = Color(0xff00B894);
  static const Color red = Color(0xffD63031);
  static const Color move = Color(0xffF5F4FD);
  static const Color present = Color(0xffDDF6F1);
  static const Color absent = Color(0xffFAE3E4);

  static ThemeData lightTheme = ThemeData(
     bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: grey,
      selectedItemColor: primaryColor,
      unselectedItemColor: black,

      type: BottomNavigationBarType.fixed,
    ),

   
    textTheme: TextTheme(
      displaySmall: TextStyle(
        color: black,
        fontSize: 36,
        fontWeight: FontWeight.w600,
      ),
      headlineLarge: TextStyle(
        color: black,
        fontSize: 32,
        fontWeight: FontWeight.w600,
      ),
      headlineMedium: TextStyle(
        color: black,
        fontSize: 28,
        fontWeight: FontWeight.w500,
      ),
      headlineSmall: TextStyle(
        color: black,
        fontSize: 24,
        fontWeight: FontWeight.w500,
      ),
      titleLarge: TextStyle(
        color: white,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      titleMedium: TextStyle(
        color: white,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      titleSmall: TextStyle(
        color: white,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        // color: grey,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),

      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: primaryColor),
        borderRadius: BorderRadius.circular(16),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: primaryColor),
        borderRadius: BorderRadius.circular(16),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: red),
        borderRadius: BorderRadius.circular(16),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: red),
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}
