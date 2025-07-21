import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final ThemeData appDarkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: const Color(0xFF7B61FF),
  scaffoldBackgroundColor: const Color(0xFF181E2A),
  cardColor: const Color(0xFF232D3A),
  textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).copyWith(
    headlineLarge: GoogleFonts.poppins(
      fontWeight: FontWeight.w900,
      color: Colors.white,
      fontSize: 28,
    ),
    headlineMedium: GoogleFonts.poppins(
      fontWeight: FontWeight.w800,
      color: Colors.white,
      fontSize: 24,
    ),
    headlineSmall: GoogleFonts.poppins(
      fontWeight: FontWeight.w700,
      color: Colors.white,
      fontSize: 20,
    ),
    titleLarge: GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      color: Colors.white,
      fontSize: 18,
    ),
    titleMedium: GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      color: Colors.white,
      fontSize: 16,
    ),
    titleSmall: GoogleFonts.poppins(
      fontWeight: FontWeight.w500,
      color: const Color(0xFFB6B8C6),
      fontSize: 14,
    ),
    bodyLarge: GoogleFonts.poppins(
      color: Colors.white,
      fontSize: 16,
    ),
    bodyMedium: GoogleFonts.poppins(
      color: const Color(0xFFB6B8C6),
      fontSize: 14,
    ),
    bodySmall: GoogleFonts.poppins(
      color: const Color(0xFF7B849C),
      fontSize: 12,
    ),
  ),
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF7B61FF),
    secondary: Color(0xFF7BFFB0),
    surface: Color(0xFF232D3A),
    onPrimary: Colors.white,
    onSecondary: Colors.black,
    onSurface: Colors.white,
  ),
  cardTheme: CardThemeData(
    color: const Color(0xFF232D3A),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    elevation: 0,
    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF7B61FF),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
      elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF232A3A),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFF7B61FF), width: 2),
    ),
    hintStyle: GoogleFonts.poppins(color: const Color(0xFF7B849C)),
    labelStyle: GoogleFonts.poppins(color: const Color(0xFFB6B8C6)),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: const Color(0xFF232D3A),
    elevation: 0,
    iconTheme: const IconThemeData(color: Colors.white),
    titleTextStyle: GoogleFonts.poppins(
      color: Colors.white,
      fontWeight: FontWeight.w700,
      fontSize: 20,
    ),
    centerTitle: true,
  ),
  iconTheme: const IconThemeData(color: Color(0xFF7B61FF)),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF232D3A),
    selectedItemColor: Color(0xFF7B61FF),
    unselectedItemColor: Color(0xFF7B849C),
    showUnselectedLabels: true,
    type: BottomNavigationBarType.fixed,
    elevation: 8,
  ),
);

// Custom gradients for the app
class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7B61FF), Color(0xFF9B7BFF)],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color.fromRGBO(24, 24, 24,1),
      Color.fromRGBO(58, 58, 58, 1),
    ],
    stops: [0.012, 0.898],
  );
  
  static const LinearGradient walletGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7B61FF), Color(0xFF4A90E2)],
  );
  
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7BFFB0), Color(0xFF4CAF50)],
  );
}

// Custom colors for the app
class AppColors {
  static const Color primary = Color(0xFF7B61FF);
  static const Color secondary = Color(0xFF7BFFB0);
  static const Color background = Color(0xFF181E2A);
  static const Color surface = Color(0xFF232D3A);
  static const Color card = Color(0xFF232A3A);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB6B8C6);
  static const Color textTertiary = Color(0xFF7B849C);
  static const Color success = Color(0xFF7BFFB0);
  static const Color warning = Color(0xFFFFB74D);
  static const Color error = Color(0xFFFF6B6B);
  static const Color gold = Color(0xFFFFD700);
}

final ThemeData appLightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: const Color(0xFF7B61FF),
  scaffoldBackgroundColor: const Color(0xFFF5F6FA),
  cardColor: const Color(0xFFF5F5F5),
  textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme).copyWith(
    headlineSmall: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
    bodyLarge: const TextStyle(color: Colors.black87),
    bodyMedium: const TextStyle(color: Colors.black54),
  ),
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF7B61FF),
    secondary: Color(0xFF7B849C),
    surface: Color(0xFFF5F5F5),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
  ),
  cardTheme: CardThemeData(
    color: const Color(0xFFF5F5F5),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    elevation: 8,
    margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF7B61FF),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      textStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
      elevation: 4,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFFF5F5F5),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    hintStyle: const TextStyle(color: Colors.black38),
    labelStyle: const TextStyle(color: Colors.black54),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFF5F5F5),
    elevation: 0,
    iconTheme: IconThemeData(color: Color(0xFF7B61FF)),
    titleTextStyle: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20, fontFamily: 'Poppins'),
  ),
  iconTheme: const IconThemeData(color: Color(0xFF7B61FF)),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFFF5F5F5),
    selectedItemColor: Color(0xFF7B61FF),
    unselectedItemColor: Color(0xFF7B849C),
    showUnselectedLabels: true,
    type: BottomNavigationBarType.fixed,
  ),
); 