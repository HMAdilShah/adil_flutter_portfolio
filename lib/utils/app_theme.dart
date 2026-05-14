import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Navy dark backgrounds
  static const Color bg = Color(0xFF020818);
  static const Color bgCard = Color(0xFF071735);
  static const Color bgCardLight = Color(0xFF0A1E42);
  static const Color bgCardHover = Color(0xFF0D2254);

  // Accent — electric blue
  static const Color accent = Color(0xFF3B82F6);
  static const Color accentBright = Color(0xFF60A5FA);
  static const Color accentGlow = Color(0x593B82F6);
  static const Color indigo = Color(0xFF6366F1);

  // Secondary accents
  static const Color teal = Color(0xFF14B8A6);
  static const Color gold = Color(0xFFF59E0B);
  static const Color rose = Color(0xFFF43F5E);
  static const Color green = Color(0xFF22C55E);
  static const Color purple = Color(0xFF8B5CF6);

  // Text
  static const Color textPrimary = Color(0xFFE2EAF8);
  static const Color textSecondary = Color(0xFF8BA3CC);
  static const Color textMuted = Color(0xFF3D5A8A);

  // Border
  static const Color border = Color(0x2E3880FF);

  // Gradients
  static const LinearGradient accentGrad = LinearGradient(
    colors: [accent, indigo],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGrad = LinearGradient(
    colors: [bg, Color(0xFF040F24)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static BoxDecoration cardDecoration({Color? borderColor, double radius = 16}) =>
      BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? border, width: 1),
      );

  static BoxDecoration glowCard({required Color color, double radius = 16}) =>
      BoxDecoration(
        color: bgCard,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: color.withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.1), blurRadius: 24, spreadRadius: 2),
        ],
      );
}

class AppTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          secondary: AppColors.indigo,
          surface: AppColors.bgCard,
        ),
        textTheme: GoogleFonts.dmSansTextTheme(ThemeData.dark().textTheme),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: WidgetStateProperty.all(AppColors.bgCardHover),
          trackColor: WidgetStateProperty.all(AppColors.bgCard),
        ),
      );
}

class Txt {
  static TextStyle display(BuildContext ctx) => GoogleFonts.syne(
        fontSize: _clamp(ctx, 36, 72),
        fontWeight: FontWeight.w800,
        letterSpacing: -2,
        height: 1.05,
        color: AppColors.textPrimary,
      );

  static TextStyle heading(BuildContext ctx) => GoogleFonts.syne(
        fontSize: _clamp(ctx, 20, 28),
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );

  static TextStyle label(BuildContext ctx) => GoogleFonts.dmSans(
        fontSize: _clamp(ctx, 13, 15),
        color: AppColors.textSecondary,
        height: 1.7,
      );

  static TextStyle code(BuildContext ctx) => GoogleFonts.jetBrainsMono(
        fontSize: _clamp(ctx, 11, 13),
        color: AppColors.accentBright,
      );

  static double _clamp(BuildContext ctx, double min, double max) {
    final w = MediaQuery.of(ctx).size.width;
    if (w < 600) return min;
    if (w > 1400) return max;
    return min + (max - min) * ((w - 600) / 800);
  }
}

bool isDesktop(BuildContext ctx) => MediaQuery.of(ctx).size.width >= 1024;
bool isTablet(BuildContext ctx) => MediaQuery.of(ctx).size.width >= 600;
double hPad(BuildContext ctx) {
  final w = MediaQuery.of(ctx).size.width;
  if (w > 1400) return (w - 1400) / 2 + 60;
  if (w > 900) return 60;
  if (w > 600) return 40;
  return 20;
}
