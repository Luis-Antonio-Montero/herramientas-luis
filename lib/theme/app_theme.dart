import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// -----------------------------------------------------------------------
/// Sistema de diseño "TOOLBOX" — concepto de taller / pegboard industrial.
/// Cada vista de la app es una "herramienta" con su propia ficha numerada,
/// como en un catálogo de ferretería. Fondo oscuro tipo taller de noche,
/// acento naranja "tool orange" (el naranja clásico de cajas de
/// herramientas), y un acento cian eléctrico como color secundario.
/// -----------------------------------------------------------------------
class AppColors {
  AppColors._();

  // Base
  static const bg = Color(0xFF0F1319);
  static const bgAlt = Color(0xFF141922);
  static const surface = Color(0xFF1B222D);
  static const surfaceAlt = Color(0xFF232B38);
  static const stroke = Color(0xFF2C3646);

  // Texto
  static const textPrimary = Color(0xFFF4F6F8);
  static const textMuted = Color(0xFF8B95A6);

  // Acentos "de taller"
  static const amber = Color(0xFFFF8A34); // naranja herramienta
  static const amberDeep = Color(0xFFE8712A);
  static const teal = Color(0xFF2DD9C4); // cian eléctrico
  static const danger = Color(0xFFFF5D5D);
  static const success = Color(0xFF43C97E);

  // Colores requeridos por la lógica de negocio (género)
  static const genderBlue = Color(0xFF4C8DFF);
  static const genderPink = Color(0xFFFF6FA5);
}

class AppTheme {
  AppTheme._();

  static TextTheme get _textTheme {
    final base = GoogleFonts.interTextTheme();
    return base
        .copyWith(
          displayLarge: GoogleFonts.spaceGrotesk(
              fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          displayMedium: GoogleFonts.spaceGrotesk(
              fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          headlineMedium: GoogleFonts.spaceGrotesk(
              fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          headlineSmall: GoogleFonts.spaceGrotesk(
              fontWeight: FontWeight.w600, color: AppColors.textPrimary),
          titleLarge: GoogleFonts.spaceGrotesk(
              fontWeight: FontWeight.w600, color: AppColors.textPrimary),
          titleMedium: GoogleFonts.spaceGrotesk(
              fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        )
        .apply(
          bodyColor: AppColors.textPrimary,
          displayColor: AppColors.textPrimary,
        );
  }

  /// Fuente monoespaciada usada para "etiquetas de catálogo" (IDs, datos
  /// numéricos, códigos) — refuerza el concepto de ficha técnica de taller.
  static TextStyle get tagFont => GoogleFonts.jetBrainsMono(
        fontWeight: FontWeight.w600,
        letterSpacing: 1.1,
      );

  static ThemeData get dark {
    final base = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.surface,
        primary: AppColors.amber,
        secondary: AppColors.teal,
        error: AppColors.danger,
      ),
      textTheme: _textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontWeight: FontWeight.w700,
          fontSize: 20,
          color: AppColors.textPrimary,
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.stroke),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceAlt,
        labelStyle: const TextStyle(color: AppColors.textMuted),
        hintStyle: const TextStyle(color: AppColors.textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.stroke),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.stroke),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.amber, width: 1.6),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.amber,
          foregroundColor: const Color(0xFF1A1000),
          textStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surfaceAlt,
        labelStyle: const TextStyle(color: AppColors.textPrimary),
        side: const BorderSide(color: AppColors.stroke),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.stroke),
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
    );
    return base;
  }
}
