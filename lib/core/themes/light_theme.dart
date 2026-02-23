import 'package:flutter/material.dart';

import '../constansts/color_manger.dart';
import '../resource/font_manager.dart';

class LightTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: ColorManager.primaryLight, //--------------
    scaffoldBackgroundColor:
        ColorManager.scaffoldColorLight, //-----------------
    colorScheme: ColorScheme.light(
      //-----------------
      primary: ColorManager.primaryLight,
      secondary: ColorManager.primaryDark,
      surface: ColorManager.surfaceLight, // ------------------
      //error: ColorManager.error,
      onError: Colors.white,
    ),
    appBarTheme: AppBarTheme(
      color: ColorManager.primaryLight,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        color: ColorManager.textDark,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: ThemeData.dark().textTheme.apply().copyWith(
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      //---------heading large---------------
      headlineLarge: TextStyle(
        fontSize: FontSize.s28,
        fontWeight: FontWeightManager.semiBold600,
        color: ColorManager.textDark,
      ),

      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),

      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      // --------------- body large
      bodyLarge: TextStyle(
        fontSize: FontSize.s16,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.textDark,
      ),

      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
