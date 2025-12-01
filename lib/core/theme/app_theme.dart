import 'package:flutter/material.dart';

class AppColors {
  static const Color lavender = Color(0xFFA88CE8);
  static const Color lightPurple = Color(0xFFD9CEF6);
  static const Color lightYellow = Color(0xFFFFE99E);
  static const Color lightGrey = Color(0xFFF6F6F6);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Color(0xFF9E9E9E);
  static const Color darkGrey = Color(0xFF424242);
  static const Color background = Colors
      .white; // Minimalist usually has white background or very light grey
}

class AppTextStyles {
  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: AppColors.black,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle title = TextStyle(
    fontSize: 18,
    color: AppColors.black,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle name = TextStyle(
    fontSize: 16,
    color: AppColors.black,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle label = TextStyle(
    fontSize: 12,
    color: AppColors.grey,
    fontWeight: FontWeight.normal,
  );
}

ThemeData getTheme() {
  return ThemeData(
    primaryColor: AppColors.lavender,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: 'Pretendard', // Assuming a nice font, or default
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.lavender,
      surface: AppColors.white,
      //background: AppColors.background,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: AppTextStyles.title,
      iconTheme: IconThemeData(color: AppColors.black),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.lavender,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: AppTextStyles.title.copyWith(fontSize: 16),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
