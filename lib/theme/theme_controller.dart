import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

const defaultPrimary = Color(0xff0000ff);
final ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.blue,
    brightness: Brightness.light,
  ),
  useMaterial3: false,
  primaryColor: Colors.black,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: defaultPrimary,
    elevation: 0.0,
  ),
  brightness: Brightness.light,
  fontFamily: 'Gotham',
);

Color neutralGreen = const Color(0xffdce0d9);
Color neutralLight = const Color(0xfffbf6ef);
Color neutralOrange = const Color(0xffead7c3);
final ThemeData neutralTheme = ThemeData(
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.blue,
    brightness: Brightness.light,
  ),
  useMaterial3: false,
  primaryColor: neutralOrange,
  scaffoldBackgroundColor: neutralLight,
  appBarTheme: AppBarTheme(
    backgroundColor: neutralOrange,
    elevation: 0.0,
  ),
  brightness: Brightness.light,
  fontFamily: 'Gotham',
);

final ThemeData americaTheme = ThemeData(
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.blue,
    brightness: Brightness.light,
  ),
  useMaterial3: false,
  primaryColor: Colors.black,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: americaRed,
    elevation: 0.0,
  ),
  brightness: Brightness.light,
  fontFamily: 'Gotham',
);

Color americaBlue = const Color(0xff002868);
Color americaRed = const Color(0xffbf0a30);

final ThemeData darkTheme = ThemeData(
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.blue,
    brightness: Brightness.dark,
  ),
  useMaterial3: false,
  brightness: Brightness.dark,
  primaryColor: Colors.black,
  scaffoldBackgroundColor: Colors.black,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.black,
    elevation: 0.0,
  ),
  fontFamily: 'Gotham',
);
Color midnightBgColor = const Color(0xff0b0d14);
Color midnightBottomColor = const Color(0xff111627);
Color midnightTextFieldColor = const Color(0xff2d394d);
Color midnightBoxColor = const Color(0xFF08145B);
final ThemeData midnightTheme = ThemeData(
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.blue,
    brightness: Brightness.dark,
  ),
  useMaterial3: false,
  brightness: Brightness.dark,
  primaryColor: midnightBgColor,
  scaffoldBackgroundColor: midnightBgColor,
  appBarTheme: AppBarTheme(
    backgroundColor: midnightBgColor,
    elevation: 0.0,
  ),
  fontFamily: 'Gotham',
);

Color oceanBg = const Color(0xfff8f7ff);
Color oceanPurple = const Color(0xff9381ff);
Color oceanLight = const Color(0xffb8b8ff);
final ThemeData oceanTheme = ThemeData(
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.blue,
    brightness: Brightness.light,
  ),
  useMaterial3: false,
  primaryColor: Colors.black,
  scaffoldBackgroundColor: oceanBg,
  appBarTheme: AppBarTheme(
    backgroundColor: oceanPurple,
    elevation: 0.0,
  ),
  brightness: Brightness.light,
  fontFamily: 'Gotham',
);

const wolverineBlue = Color(0xff01274c);
const Color wolverineYellow = Color(0xffffca06);

final ThemeData wolverineTheme = ThemeData(
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.blue,
    brightness: Brightness.light,
  ),
  useMaterial3: false,
  primaryColor: wolverineYellow,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: wolverineBlue,
    elevation: 0.0,
  ),
  brightness: Brightness.light,
  fontFamily: 'Gotham',
);

const Color spartanGreen = Color(0xff014e3a);

final ThemeData spartanTheme = ThemeData(
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.blue,
    brightness: Brightness.light,
  ),
  useMaterial3: false,
  primaryColor: spartanGreen,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: spartanGreen,
    elevation: 0.0,
  ),
  brightness: Brightness.light,
  fontFamily: 'Gotham',
);

class ThemeController extends GetxController {
  final Rx<ThemeData> _currentTheme = lightTheme.obs;

  ThemeData get currentTheme => _currentTheme.value;

  void toggleTheme(int v) {
    if (v == 0) {
      _currentTheme.value = lightTheme;
      update();
      log('LIGHT THEME');
    }
    if (v == 1) {
      _currentTheme.value = darkTheme;
      update();
      log('DARK THEME');
    }
    if (v == 2) {
      _currentTheme.value = midnightTheme;
      update();
      log('MIDNIGHT THEME');
    }
    if (v == 3) {
      _currentTheme.value = americaTheme;
      update();
      log('AMERICA THEME');
    }
    if (v == 4) {
      _currentTheme.value = neutralTheme;
      update();
      log('NEUTRAL THEME');
    }
    if (v == 5) {
      _currentTheme.value = oceanTheme;
      update();
      log('OCEAN THEME');
    }
    if (v == 6) {
      _currentTheme.value = wolverineTheme;
      update();
      log('WOLVERINE THEME');
    }
    if (v == 7) {
      _currentTheme.value = spartanTheme;
      update();
      log('SPARTAN THEME');
    }
    log(v.toString());
  }
}
