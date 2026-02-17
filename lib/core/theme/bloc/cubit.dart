import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c17_st/core/theme/base_theme.dart';
import 'package:news_c17_st/core/theme/bloc/states.dart';
import 'package:news_c17_st/core/theme/dark_theme.dart';
import 'package:news_c17_st/core/theme/light_theme.dart';

class ThemeCubit extends Cubit<ThemeStates> {
  ThemeCubit() : super(ThemeInitState());

  static ThemeCubit get(context) => BlocProvider.of(context);

  ThemeMode themeMode = ThemeMode.light;
  BaseColors baseColors = LightTheme();

  void changeTheme(ThemeMode mode) {
    themeMode = mode;
    if (themeMode == ThemeMode.light) {
      baseColors = LightTheme();
    } else {
      baseColors = DarkTheme();
    }
    emit(ThemeChangedState());
  }
}
