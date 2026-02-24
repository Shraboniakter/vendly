import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constansts/color_manger.dart';
import '../resource/font_manager.dart';

class LightTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,

    // Main background and surface colors
    primaryColor: ColorManager.primaryLight,
    scaffoldBackgroundColor: ColorManager.scaffoldColorLight,
    cardColor: ColorManager.cardLight,

    // Color scheme defines specific roles for colors (primary, secondary, etc.)
    colorScheme: ColorScheme.light(
      primary: ColorManager.primaryLight,
      onPrimary: ColorManager.grey300,
      secondary: ColorManager.primaryDark,
      surface: ColorManager.surfaceLight,
      onError: Colors.white,
    ),

    // Customizes the top AppBar look and Status Bar icons
    appBarTheme: AppBarTheme(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      color: ColorManager.primaryLight,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        color: ColorManager.textDark,
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
      ),
    ),

    // Typography configuration for the entire app
    textTheme: ThemeData.light().textTheme.copyWith(
      // Headline styles for large titles/headings
      headlineSmall: TextStyle(
        fontSize: FontSize.s20,
        fontWeight: FontWeight.bold,
        color: ColorManager.textDark,
      ),
      headlineMedium: TextStyle(
        fontSize: FontSize.s24,
        fontWeight: FontWeight.bold,
        color: ColorManager.textDark,
      ),
      headlineLarge: TextStyle(
        fontSize: FontSize.s28,
        fontWeight: FontWeightManager.semiBold600,
        color: ColorManager.textDark,
      ),

      // Title styles for subheadings or specific labels
      titleSmall: TextStyle(
        fontSize: FontSize.s14,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.textDark,
      ),
      titleMedium: TextStyle(
        fontSize: FontSize.s16,
        fontWeight: FontWeightManager.semiBold600,
        color: ColorManager.textDark,
      ),
      titleLarge: TextStyle(
        fontSize: FontSize.s18,
        fontWeight: FontWeightManager.semiBold600,
        color: ColorManager.textDark,
      ),

      // Body styles for regular paragraph or description text
      bodySmall: TextStyle(
        fontSize: FontSize.s12,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.greyLightText,
      ),
      bodyMedium: TextStyle(
        fontSize: FontSize.s14,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.textDark,
      ),
      bodyLarge: TextStyle(
        fontSize: FontSize.s16,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.textDark,
      ),

      // Label styles for buttons and small tags
      labelSmall: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      labelMedium: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      labelLarge: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),

    // Global style for all ElevatedButtons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    ),

    // Configuration for TextFields (Borders, Hints, and Errors)
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: Colors.grey.shade400,
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Colors.grey.shade50, width: 0.5),
      ),
      // Default border state
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24.r),
        borderSide: BorderSide(color: ColorManager.black4),
      ),
      // Border state when user clicks on the field
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24.r),
        borderSide: BorderSide(color: ColorManager.black4, width: 1.5),
      ),
      // Border state for validation failure
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24.r),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24.r),
        borderSide: const BorderSide(color: Colors.red),
      ),
    ),
  );
}
