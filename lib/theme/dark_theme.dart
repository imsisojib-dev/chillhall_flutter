import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/material.dart';

class DarkTheme{
  static ThemeData buildAppDarkTheme() {
    final base = ThemeData.dark();
    return base.copyWith(
      bottomAppBarTheme: const BottomAppBarThemeData(
        color: AppColors.darkBottomAppBarBackground,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.darkDrawerBackground,
        modalBackgroundColor: Colors.black.withOpacity(0.7),
      ),
      cardColor: AppColors.darkCardBackground,
      chipTheme: _buildChipTheme(
        AppColors.blue200,
        AppColors.darkChipBackground,
        Brightness.dark,
      ),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.blue200,
        //primaryVariant: AppColors.blue300,
        secondary: AppColors.orange300,
        //secondaryVariant: AppColors.orange300,
        surface: AppColors.black800,
        error: AppColors.red200,
        onPrimary: AppColors.black900,
        onSecondary: AppColors.black900,
        onBackground: AppColors.white50,
        onSurface: AppColors.white50,
        onError: AppColors.black900,
        background: AppColors.black900,
      ),
      textTheme: _buildReplyDarkTextTheme(base.textTheme),
      scaffoldBackgroundColor: AppColors.black900,
    );
  }

  static ChipThemeData _buildChipTheme(
      Color primaryColor,
      Color chipBackground,
      Brightness brightness,
      ) {
    return ChipThemeData(
      backgroundColor: primaryColor.withOpacity(0.12),
      disabledColor: primaryColor.withOpacity(0.87),
      selectedColor: primaryColor.withOpacity(0.05),
      secondarySelectedColor: chipBackground,
      padding: const EdgeInsets.all(4),
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.normal,
        fontSize: 14,
        letterSpacing: -0.05,
        color: brightness == Brightness.dark
            ? AppColors.white50
            : AppColors.black900,
      ),
      secondaryLabelStyle: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.normal,
        fontSize: 14,
        letterSpacing: -0.05,
        color: AppColors.white50,
      ),
      brightness: brightness,
    );
  }

  static TextTheme _buildReplyDarkTextTheme(TextTheme base) {
    return base.copyWith(
      displayLarge: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.w600,
        fontSize: 34,
        letterSpacing: 0.4,
        height: 0.9,
        color: AppColors.white50,
      ),
      displayMedium: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.bold,
        fontSize: 24,
        letterSpacing: 0.27,
        color: AppColors.white50,
      ),
      displaySmall: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.w600,
        fontSize: 20,
        letterSpacing: 0.18,
        color: AppColors.white50,
      ),
      labelMedium: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.w600,
        fontSize: 14,
        letterSpacing: -0.04,
        color: AppColors.white50,
      ),
      bodyLarge: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.normal,
        fontSize: 16,
        letterSpacing: 0.2,
        color: AppColors.white50,
      ),
      bodyMedium: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.normal,
        fontSize: 14,
        letterSpacing: -0.05,
        color: AppColors.white50,
      ),
      bodySmall: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.normal,
        fontSize: 12,
        letterSpacing: 0.2,
        color: AppColors.white50,
      ),
    );
  }
}

