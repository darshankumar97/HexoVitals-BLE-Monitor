import 'package:flutter/material.dart';

final ThemeData hxThemeData = new ThemeData(
  brightness: Brightness.light,
  primaryColor: HxColors.primary,
  primaryColorBrightness: Brightness.dark,
  scaffoldBackgroundColor: HxColors.background,
  canvasColor: HxColors.surface,
  cardColor: HxColors.surface,
  dividerColor: HxColors.border,
  accentColor: HxColors.secondary,
  accentColorBrightness: Brightness.dark,
  appBarTheme: AppBarTheme(
    color: HxColors.primary,
    elevation: 0.5,
    iconTheme: IconThemeData(color: Colors.white),
    textTheme: TextTheme(
      headline6: TextStyle(
        color: Colors.white,
        fontSize: 19.0,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: HxColors.secondary,
    foregroundColor: Colors.white,
    elevation: 4.0,
  ),
  textTheme: TextTheme(
    bodyText1: TextStyle(color: HxColors.textPrimary, fontSize: 15.0),
    bodyText2: TextStyle(color: HxColors.textSecondary, fontSize: 13.0),
    subtitle1: TextStyle(color: HxColors.textPrimary, fontWeight: FontWeight.w600),
    subtitle2: TextStyle(color: HxColors.textSecondary),
  ),
);

class HxColors {
  HxColors._();

  static const Color primary = const Color(0xFF1E3A8A);
  static const Color secondary = const Color(0xFF0EA5A4);
  static const Color background = const Color(0xFFF3F6FB);
  static const Color surface = const Color(0xFFFFFFFF);
  static const Color textPrimary = const Color(0xFF111827);
  static const Color textSecondary = const Color(0xFF4B5563);
  static const Color border = const Color(0xFFD7DFEA);
  static const Color shadow = const Color(0x1A1E293B);

  static const _hxPrimaryValue = 0xFF1E3A8A;

  static const MaterialColor hxBlue = const MaterialColor(
    _hxPrimaryValue,
    const <int, Color>{
      50: const Color(0xFFE8EDFB),
      100: const Color(0xFFC4D0F4),
      200: const Color(0xFF9FB2ED),
      300: const Color(0xFF7894E5),
      400: const Color(0xFF567DDF),
      500: const Color(_hxPrimaryValue),
      600: const Color(0xFF183072),
      700: const Color(0xFF13265A),
      800: const Color(0xFF0E1C41),
      900: const Color(0xFF081228),
    },
  );
}