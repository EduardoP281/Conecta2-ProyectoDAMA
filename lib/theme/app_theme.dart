import 'package:flutter/material.dart';

class AppTheme {
  // Paleta de colores consistente
  static const Color primaryColor = Color(0xFF00B4D8); // Azul vibrante
  static const Color secondaryColor = Color(0xFF0077B6); // Azul oscuro
  static const Color accentColor = Color(0xFF90E0EF); // Celeste claro
  static const Color backgroundColor = Color(0xFFF8F9FA);

  static ThemeData get theme {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: secondaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
      ),
      fontFamily: 'Roboto', // Tipografía estándar y limpia
    );
  }
}