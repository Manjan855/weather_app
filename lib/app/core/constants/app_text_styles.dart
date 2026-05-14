import 'package:flutter/material.dart';
import 'package:weather_app/app/core/constants/app_colors.dart';

class AppTextStyles {
  static const TextStyle temperature = TextStyle(
    fontSize: 80,
    fontWeight: FontWeight.w200,
    color: AppColors.textPrimary,
  );
  static const TextStyle cityName = TextStyle(
    fontSize: 56,
    fontWeight: FontWeight(600),
    color: AppColors.textSecondary,
  );
   static const TextStyle condition = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );
}
