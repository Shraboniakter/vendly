import 'package:david_nlm_orderid/core/constansts/color_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resource/font_manager.dart';

class DarkTheme {
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    // Core background and surface colors for dark mode
    primaryColor: ColorManager.primaryDark,
    scaffoldBackgroundColor: ColorManager.scaffoldColorDark,
    cardColor: ColorManager.cardDark,

    // Defines the semantic color scheme for dark mode components
    colorScheme: ColorScheme.dark(
      primary: ColorManager.primaryDark,
      onPrimary: ColorManager.grey300,
      secondary: ColorManager.primaryLight,
      surface: ColorManager.surfaceDark,
      error: ColorManager.red,
    ),

    // Configuration for the top AppBar and System Status Bar icons
    appBarTheme: AppBarTheme(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      backgroundColor: ColorManager.primaryDark,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: ColorManager.textLight,
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
      ),
    ),

    // Comprehensive Typography configuration for Dark Mode
    textTheme: ThemeData.dark().textTheme.apply().copyWith(
      // Heading styles (Headline)
      headlineSmall: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.bold,
        color: ColorManager.textLight,
      ),
      headlineMedium: TextStyle(
        fontSize: 28.sp,
        fontWeight: FontWeight.bold,
        color: ColorManager.textLight,
      ),
      headlineLarge: TextStyle(
        fontSize: FontSize.s28,
        fontWeight: FontWeightManager.semiBold600,
        color: ColorManager.textLight,
      ),

      // Subheading styles (Title)
      titleSmall: TextStyle(
        fontSize: FontSize.s14,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.textLight,
      ),
      titleMedium: TextStyle(
        fontSize: FontSize.s16,
        fontWeight: FontWeightManager.semiBold600,
        color: ColorManager.textLight,
      ),
      titleLarge: TextStyle(
        fontSize: FontSize.s18,
        fontWeight: FontWeightManager.semiBold600,
        color: ColorManager.textLight,
      ),

      // Paragraph and description styles (Body)
      bodySmall: TextStyle(
        fontSize: FontSize.s12,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.greyLightText,
      ),
      bodyMedium: TextStyle(
        fontSize: FontSize.s14,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.textLight,
      ),
      bodyLarge: TextStyle(
        fontSize: FontSize.s16,
        fontWeight: FontWeightManager.regular400,
        color: ColorManager.textLight,
      ),

      // Small UI elements styles (Label)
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

    // Global styling for Elevated Buttons in dark mode
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.primaryDark,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    ),

    // Consistent styling for all InputFields (TextFields)
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: Colors.grey.shade400, // Adjusted color for better contrast
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Colors.grey.shade50, width: 0.5),
      ),
      // Default state when not focused
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24.r),
        borderSide: BorderSide(color: ColorManager.black4),
      ),
      // State when the field is active/focused
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24.r),
        borderSide: BorderSide(color: ColorManager.black4, width: 1.5),
      ),
      // State when input fails validation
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
