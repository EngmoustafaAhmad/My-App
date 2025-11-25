import 'package:flutter/material.dart';




ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor:const Color.fromARGB(255, 39, 38, 38),
  scaffoldBackgroundColor: const Color(0xFF111827),
  cardColor: const Color(0xFF1C1C1E),
  textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.white70)),
  iconTheme: const IconThemeData(color: Colors.white),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: const Color(0xFF0D0D0D),
    selectedItemColor: const Color(0xFF3B82F6),
    unselectedItemColor: Colors.grey.shade600,
    showUnselectedLabels: true,
    unselectedIconTheme: const IconThemeData(size: 25),
    unselectedLabelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    selectedIconTheme: const IconThemeData(size: 30),
    selectedLabelStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
  ),
  listTileTheme: const ListTileThemeData(
    iconColor: Colors.white,
    textColor: Colors.white,
    titleTextStyle: TextStyle(fontSize: 24),
  ),
  colorScheme: ColorScheme.fromSwatch(brightness: Brightness.dark).copyWith(
    primary: const Color(0xFF3B82F6),
    secondary: const Color(0xFF6D28D9),
  ),
  switchTheme: SwitchThemeData(
    thumbIcon: WidgetStateProperty.all(Icon(Icons.wb_sunny, size: 14)),
    thumbColor: WidgetStateProperty.all(Colors.blue),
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
