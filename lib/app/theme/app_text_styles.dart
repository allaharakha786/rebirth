import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_dimens.dart';

class AppTextStyles {
  AppTextStyles._();

  static const playfairFamily = 'serif';
  static const interFamily = 'sans-serif';

  static TextStyle playfair({
    double size = 16,
    FontWeight weight = FontWeight.w600,
    Color color = AppColors.textPrimary,
    double? letterSpacing,
    double? height,
    FontStyle style = FontStyle.normal,
  }) {
    return TextStyle(
      fontFamily: playfairFamily,
      fontFamilyFallback: const ['Georgia', 'Times New Roman', 'serif'],
      fontSize: AppDimens.sp(size),
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      fontStyle: style,
    );
  }

  static TextStyle inter({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.textSecondary,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontFamily: interFamily,
      fontFamilyFallback: const ['Roboto', 'sans-serif'],
      fontSize: AppDimens.sp(size),
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle get brand => playfair(
        size: 16,
        weight: FontWeight.w600,
        color: AppColors.gold,
        letterSpacing: 5.4,
      );

  static TextStyle get brandLarge => playfair(
        size: 40,
        weight: FontWeight.w600,
        color: AppColors.gold,
        letterSpacing: 8,
      );

  static TextStyle get screenTitle =>
      playfair(size: 28, weight: FontWeight.w700, height: 1.2);

  static TextStyle get quote =>
      playfair(size: 26, weight: FontWeight.w700, height: 1.28);

  static TextStyle get body =>
      inter(size: 14.5, height: 1.5, color: AppColors.textSecondary);

  static TextStyle get button => inter(
        size: 14,
        weight: FontWeight.w700,
        color: AppColors.buttonText,
        letterSpacing: 1.4,
      );
}
