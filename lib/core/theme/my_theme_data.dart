import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_c17_st/core/theme/dark_theme.dart';
import 'package:news_c17_st/core/theme/light_theme.dart';

class MyThemeData {
  static final LightTheme _lightColors = LightTheme();
  static final DarkTheme _darkColors = DarkTheme();

  static ThemeData get lightTheme => ThemeData(
    textSelectionTheme: TextSelectionThemeData(
      cursorColor:_lightColors.secondary ,
      selectionHandleColor:_lightColors.secondary , // دي اللي بتغير لون "النقطة"
    ),
    scaffoldBackgroundColor: _lightColors.background,
    primaryColor: _lightColors.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: _lightColors.primary,
      iconTheme: IconThemeData(color: _lightColors.secondary),
      titleTextStyle: GoogleFonts.inter(
        color: _lightColors.secondary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    colorScheme: ColorScheme.light(
      primary: _lightColors.primary,
      secondary: _lightColors.secondary,
      surface: _lightColors.surface,
      error: _lightColors.error,
      background: _lightColors.background,
    ),
    textTheme: TextTheme(
      bodyMedium: GoogleFonts.inter(color: _lightColors.secondary),
      bodyLarge: GoogleFonts.inter(color: _lightColors.secondary),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    textSelectionTheme: TextSelectionThemeData(
      cursorColor:_darkColors.secondary ,
      selectionHandleColor:_darkColors.secondary ,
    ),
    scaffoldBackgroundColor: _darkColors.background,
    primaryColor: _darkColors.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: _darkColors.primary,
      iconTheme: IconThemeData(color: _darkColors.secondary),
      titleTextStyle: GoogleFonts.inter(
        color: _darkColors.secondary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    colorScheme: ColorScheme.dark(
      primary: _darkColors.primary,
      secondary: _darkColors.secondary,
      surface: _darkColors.surface,
      error: _darkColors.error,
      background: _darkColors.background,
    ),
    textTheme: TextTheme(
      bodyMedium: GoogleFonts.inter(color: _darkColors.secondary),
      bodyLarge: GoogleFonts.inter(color: _darkColors.secondary),
    ),
  );
}
