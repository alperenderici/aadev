import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Look of d_art: black, thin lines, and an accent borrowed from the piece
class ArtTheme {
  ArtTheme._();

  static const Color background = Color(0xFF07070A);
  static const Color line = Color(0xFF26262E);
  static const Color text = Color(0xFFF4F4F8);
  static const Color faint = Color(0xFF85858F);

  static TextStyle title(double size, {Color color = text}) =>
      GoogleFonts.spaceGrotesk(
        fontSize: size,
        height: 1.15,
        fontWeight: FontWeight.w600,
        letterSpacing: -size * 0.02,
        color: color,
      );

  static TextStyle mono({double size = 13, Color color = faint}) =>
      GoogleFonts.jetBrainsMono(fontSize: size, height: 1.7, color: color);
}
