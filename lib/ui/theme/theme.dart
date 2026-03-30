import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/constants.dart';

abstract class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        primary: AppColors.primaryColor,
      ),

      fontFamily: GoogleFonts.inter().fontFamily,
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontSize: 28,
          fontWeight: .w700,
        ),
        displayMedium: TextStyle(
          fontSize: 22,
          fontWeight: .w700,
          color: Colors.black,
        ),
        titleSmall: TextStyle(
          fontSize: 20,
          fontWeight: .w400,
          color: Colors.black,
        ),
        headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: .w600,
          color: Colors.black,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: .w400,
          color: Colors.black,
        ),
        labelLarge: TextStyle(
          fontSize: 15,
          fontWeight: .w400,
          color: Colors.black,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: .w400,
          color: Colors.black,
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(100, 50),
          backgroundColor: AppColors.secondaryButton,
          shape: RoundedRectangleBorder(
            borderRadius: .circular(50),
          ),
        ),
      ),
    );
  }
}
