import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const backgroundTop = Color(0xFFFBF9F5);
  static const backgroundMiddle = Color(0xFFF2EBE1);
  static const backgroundBottom = Color(0xFFE7D9C8);
  static const ink = Color(0xFF40372E);
  static const mutedInk = Color(0xFF8A7B6B);
  static const accent = Color(0xFF8E7356);
  static const accentDark = Color(0xFF6D5944);
  static const accentLight = Color(0xFFD8C4AA);

  static const backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundTop, backgroundMiddle, backgroundBottom],
  );

  static final light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: accent,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: backgroundTop,
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: ink,
        fontSize: 30,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.8,
      ),
      titleMedium: TextStyle(
        color: ink,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
      bodyMedium: TextStyle(color: mutedInk, fontSize: 14),
    ),
    sliderTheme: const SliderThemeData(
      activeTrackColor: accent,
      inactiveTrackColor: accentLight,
      thumbColor: accentDark,
      overlayColor: Color(0x268E7356),
      trackHeight: 4,
    ),
  );
}
