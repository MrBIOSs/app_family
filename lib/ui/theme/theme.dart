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
        displayMedium: TextStyle(
          fontSize: 22,
          fontWeight: .w700,
          color: Colors.black,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: .w400,
          color: Colors.black,
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(100, 50),
          backgroundColor: AppColors.secondaryButton,
          shape: RoundedRectangleBorder(
            borderRadius: AppStyle.borderCircular,
          ),
        ),
      ),
    );
  }
}
