import 'package:flutter/material.dart';

// The app colors, in one place.
const Color appGreen = Color(0xFF315C4C);
const Color appGold = Color(0xFFF2C078);
const Color appCream = Color(0xFFFAF8F3);

final ThemeData lightTheme = _buildTheme(
  ColorScheme.fromSeed(
    seedColor: appGreen,
    primary: appGreen,
    surface: appCream,
  ),
);

final ThemeData darkTheme = _buildTheme(
  ColorScheme.fromSeed(
    seedColor: const Color(0xFF84AE92),
    brightness: Brightness.dark,
  ),
);

ThemeData _buildTheme(ColorScheme colors) {
  OutlineInputBorder border(BorderSide side) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: side,
  );

  return ThemeData(
    colorScheme: colors,
    scaffoldBackgroundColor: colors.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.surfaceContainerHighest,
      border: border(BorderSide.none),
      enabledBorder: border(BorderSide.none),
      focusedBorder: border(BorderSide(color: colors.primary, width: 1.5)),
    ),
  );
}
