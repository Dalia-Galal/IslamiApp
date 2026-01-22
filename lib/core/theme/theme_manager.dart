import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_colors.dart';

abstract class ThemeManager {
  static ThemeData themeData = ThemeData(
    primaryColor: AppColors.primaryColor,
    appBarTheme: AppBarThemeData(
      backgroundColor: Colors.black
      ,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.primaryColor,
      selectedItemColor: Colors.white,
      selectedLabelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      unselectedItemColor: Colors.black,
      unselectedLabelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      showUnselectedLabels: false,
    ),
    textTheme: TextTheme(
      headlineSmall: TextStyle(color: AppColors.primaryColor,fontSize: 24,fontFamily: 'Janna'),
      titleLarge: TextStyle(fontSize: 20,color: AppColors.textColor,fontWeight: FontWeight.bold,
      fontFamily: 'Janna'),
      headlineMedium: TextStyle(fontSize: 36,color: AppColors.textColor,fontWeight: FontWeight.w700),
      titleMedium: TextStyle(fontSize: 16, color: AppColors.textColor,fontWeight: FontWeight.bold,
          fontFamily: 'Janna'),

      bodyLarge: TextStyle(fontSize: 16, color: AppColors.textColor,fontWeight: FontWeight.bold,
        fontFamily: 'Janna',),
      bodyMedium: TextStyle(fontSize: 14, color: AppColors.textColor,fontWeight: FontWeight.bold,
          fontFamily: 'Janna'),
    ),
  );
}
