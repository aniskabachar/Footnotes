// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The Footnotes palette: an archive you walk through. Paper, ink, and the
/// vermilion of an archive stamp.
abstract final class FnColors {
  static const paper = Color(0xFFF2EADB);
  static const paperDeep = Color(0xFFE4D6BC);
  static const ink = Color(0xFF1E1A16);
  static const inkSoft = Color(0xFF5E544A);
  static const rule = Color(0x331E1A16);
  static const stamp = Color(0xFFC23B1E);
  static const you = Color(0xFF1F6F6B);
  static const locked = Color(0xFF8C8172);
}

/// Monospaced "typewriter" style for labels, coordinates and footnote marks.
TextStyle mono({
  double size = 11,
  Color color = FnColors.inkSoft,
  FontWeight weight = FontWeight.w500,
  double letterSpacing = 1.4,
}) => GoogleFonts.ibmPlexMono(
  fontSize: size,
  color: color,
  fontWeight: weight,
  letterSpacing: letterSpacing,
);

ThemeData buildTheme() {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: FnColors.stamp,
        brightness: Brightness.light,
      ).copyWith(
        primary: FnColors.ink,
        onPrimary: FnColors.paper,
        secondary: FnColors.stamp,
        onSecondary: FnColors.paper,
        surface: FnColors.paper,
        onSurface: FnColors.ink,
        error: FnColors.stamp,
      );
  final base = ThemeData(colorScheme: scheme, useMaterial3: true);
  final body = GoogleFonts.workSansTextTheme(
    base.textTheme,
  ).apply(bodyColor: FnColors.ink, displayColor: FnColors.ink);
  TextStyle? display(TextStyle? s, {double spacing = -0.5}) =>
      GoogleFonts.fraunces(
        textStyle: s,
        fontWeight: FontWeight.w700,
        letterSpacing: spacing,
        color: FnColors.ink,
      );

  return base.copyWith(
    scaffoldBackgroundColor: FnColors.paper,
    textTheme: body.copyWith(
      displayLarge: display(body.displayLarge, spacing: -2),
      displayMedium: display(body.displayMedium, spacing: -1.5),
      displaySmall: display(body.displaySmall, spacing: -1),
      headlineMedium: display(body.headlineMedium),
      headlineSmall: display(body.headlineSmall),
      titleLarge: display(body.titleLarge, spacing: -0.2),
      titleMedium: display(body.titleMedium, spacing: 0),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: FnColors.ink,
        foregroundColor: FnColors.paper,
        shape: const RoundedRectangleBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        textStyle: mono(size: 13, weight: FontWeight.w600, letterSpacing: 1),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: FnColors.ink,
        side: const BorderSide(color: FnColors.ink, width: 1.5),
        shape: const RoundedRectangleBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        textStyle: mono(size: 13, weight: FontWeight.w600, letterSpacing: 1),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: FnColors.ink,
      contentTextStyle: GoogleFonts.workSans(color: FnColors.paper),
      behavior: SnackBarBehavior.floating,
      shape: const RoundedRectangleBorder(),
    ),
    dividerTheme: const DividerThemeData(color: FnColors.rule, thickness: 1),
  );
}
