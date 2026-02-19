import 'package:flutter/material.dart';
import 'package:gallery/core/theme/app_colors.dart';
import 'package:gallery/core/theme/app_fonts.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    scaffoldBackgroundColor: Colors.white,
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStateProperty.all(AppColors.greyLight),
      elevation: WidgetStateProperty.all(0),
      padding: WidgetStateProperty.all(EdgeInsets.symmetric(horizontal: 10, vertical: 8)),
      hintStyle: WidgetStateProperty.all(AppFonts.body.copyWith(color: AppColors.greySecondary)),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
    tabBarTheme: TabBarThemeData(
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(
          color: AppColors.main,
          width: 2,
        ),
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: AppFonts.robotoRegular.copyWith(color: AppColors.black),
      unselectedLabelStyle: AppFonts.robotoRegular.copyWith(color: AppColors.grey),
      dividerColor: AppColors.greyLight,
      dividerHeight: 2
    ),
  );
}
