import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: const Color(0xFF3B82F6),
  scaffoldBackgroundColor: const Color(0xFFF5F5F5),
  cardColor: Colors.white,
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Color(0xFF111827)),
  ),
  iconTheme: const IconThemeData(color: Color(0xFF111827)),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedItemColor: const Color(0xFF3B82F6),
    unselectedItemColor: Colors.grey.shade600,
    showUnselectedLabels: true,
    unselectedIconTheme: const IconThemeData(size: 25),
    unselectedLabelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    selectedIconTheme: const IconThemeData(size: 30),
    selectedLabelStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
  ),
  listTileTheme: const ListTileThemeData(
    iconColor: Color(0xFF111827),
    textColor: Color(0xFF111827),
    titleTextStyle: TextStyle(fontSize: 24),
  ),
  colorScheme: ColorScheme.fromSwatch().copyWith(
    primary: const Color(0xFF3B82F6),
    secondary: const Color(0xFF6D28D9),
  ),
  switchTheme: SwitchThemeData(
    thumbIcon: WidgetStateProperty.all(Icon(Icons.nightlight_rounded, size: 14)),
    thumbColor: WidgetStateProperty.all(Colors.black),
    
  ),
  sliderTheme: SliderThemeData(
    activeTrackColor: Colors.blue,      // اللون النشط للخط
    inactiveTrackColor: Colors.grey.shade700, // الجزء الغير نشط        // الدائرة (المؤشر)
    trackHeight: 4,                           // سمك الخط
    thumbShape: const RoundSliderThumbShape(
      enabledThumbRadius: 10,                 // حجم الدائرة
    ),
  ),
);
