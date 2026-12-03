import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Look of the 35mm section: a quiet gallery.
///
/// The archive keeps its own colours rather than following the site theme:
/// scans are judged against a neutral dark ground, so the chrome has no accent
/// of its own and the only colour comes from the film stock of each roll.
class FilmTheme {
  FilmTheme._();

  static const Color background = Color(0xFF0C0C0C);
  static const Color surfaceHigh = Color(0xFF1B1B1A);
  static const Color border = Color(0xFF282826);

  static const Color textPrimary = Color(0xFFF1F1EE);
  static const Color textSecondary = Color(0xFFA6A6A0);
  static const Color textFaint = Color(0xFF8E8E88);

  /// Italic serif for headlines
  static TextStyle display(double size, {Color color = textPrimary}) =>
      GoogleFonts.instrumentSerif(
        fontSize: size,
        height: 1,
        fontStyle: FontStyle.italic,
        letterSpacing: -size * 0.015,
        color: color,
      );

  static TextStyle body({double size = 16, Color color = textSecondary}) =>
      GoogleFonts.inter(fontSize: size, height: 1.6, color: color);

  /// Monospace labels: metadata and counters
  static TextStyle mono({double size = 13, Color color = textFaint}) =>
      GoogleFonts.jetBrainsMono(
        fontSize: size,
        height: 1.5,
        letterSpacing: 0.4,
        color: color,
      );

  /// The colour a film stock's box is known by
  static Color stockColor(String? stock) {
    if (stock == null) return const Color(0xFF55554F);
    if (stock.contains('Portra')) return const Color(0xFFD99A7C);
    if (stock.contains('Ektar')) return const Color(0xFFE2553F);
    if (stock.contains('Kodak')) return const Color(0xFFF5B82E);
    if (stock.contains('Fuji')) return const Color(0xFF3FA66B);
    if (stock.contains('Fomapan')) return const Color(0xFF4FA3B5);
    return const Color(0xFFD8D8D4);
  }
}
