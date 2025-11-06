// lib/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  //Gradiente principal (degradado lineal "Emily")
  static const LinearGradient gradientEmily = LinearGradient(
    colors: [
      Color(0xFF8A4E35), // café oscuro
      Color(0xFFD2A679), // beige claro
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Tema global de la app (usar ThemeData como "final", no const,
  // porque algunas expresiones no son constantes en tiempo de compilación)
  static final ThemeData temaEmily = ThemeData(
    // Color principal (usado como color base)
    primaryColor: const Color(0xFF8A4E35),

    // Fondo general de las pantallas
    scaffoldBackgroundColor: const Color(0xFFFFF8F3),

    // Color scheme (primary / secondary)
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: const Color(0xFF8A4E35),
      secondary: const Color(0xFFD2A679),
      background: const Color(0xFFFFF8F3),
      brightness: Brightness.light,
    ),

    // Tipografías / TextTheme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Color(0xFF8A4E35),
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Roboto',
        fontSize: 16,
        color: Colors.black87,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        elevation: 4,
      ),
    ),


    // AppBar (no const aquí: ThemeData es final)
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF8A4E35),
      foregroundColor: Colors.white,
      elevation: 3,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),

    // ---------- CardTheme ----------
    // Aquí definimos CardTheme. NOTA: usamos Colors.brown.withOpacity(...) que no es const,
    // por eso ThemeData debe ser final (no const) como está arriba.
    cardTheme: const CardThemeData(
      color: Color(0xFFF5EBDD),
      shadowColor: Colors.brown,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(15)),
      ),
    ),

    // Otros ajustes opcionales
    // dividerColor: Colors.grey[300],
  );
}
