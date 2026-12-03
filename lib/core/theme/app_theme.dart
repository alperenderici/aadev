import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The "contact sheet" palette: photo paper by day, darkroom by night.
@immutable
class SheetColors extends ThemeExtension<SheetColors> {
  /// Page background
  final Color paper;

  /// Raised surfaces: cards, menus
  final Color card;

  /// Main text
  final Color ink;

  /// Secondary text
  final Color faded;

  /// Hairlines
  final Color line;

  /// Safelight orange, the signature accent
  final Color safelight;

  /// Grease pencil used to mark up the sheet
  final Color pencil;

  /// Flutter brand blue, one shade per background for contrast
  final Color flutterBlue;

  /// Film base; lifted in the darkroom so the strip stands off the page
  final Color film;

  const SheetColors({
    required this.paper,
    required this.card,
    required this.ink,
    required this.faded,
    required this.line,
    required this.safelight,
    required this.pencil,
    required this.flutterBlue,
    required this.film,
  });

  /// Fixed film colours, for things that look the same in both themes
  static const Color filmBase = Color(0xFF14110F);
  static const Color filmPrint = Color(0xFFE8A33D);
  static const Color filmInk = Color(0xFFF3EDE4);

  static const SheetColors light = SheetColors(
    paper: Color(0xFFF1ECE2),
    card: Color(0xFFFBF8F2),
    ink: Color(0xFF191613),
    faded: Color(0xFF645C52),
    line: Color(0x29191613),
    safelight: Color(0xFFC7420A),
    pencil: Color(0xFFC81E1E),
    flutterBlue: Color(0xFF0553B1),
    film: filmBase,
  );

  static const SheetColors dark = SheetColors(
    paper: Color(0xFF0F0D0C),
    card: Color(0xFF1A1715),
    ink: Color(0xFFF3EDE4),
    faded: Color(0xFFA79D90),
    line: Color(0x26F3EDE4),
    safelight: Color(0xFFFF6B35),
    pencil: Color(0xFFFFD23F),
    flutterBlue: Color(0xFF54C5F8),
    film: Color(0xFF2B2521),
  );

  @override
  SheetColors copyWith() => this;

  @override
  SheetColors lerp(ThemeExtension<SheetColors>? other, double t) {
    if (other is! SheetColors) return this;
    return SheetColors(
      paper: Color.lerp(paper, other.paper, t)!,
      card: Color.lerp(card, other.card, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      faded: Color.lerp(faded, other.faded, t)!,
      line: Color.lerp(line, other.line, t)!,
      safelight: Color.lerp(safelight, other.safelight, t)!,
      pencil: Color.lerp(pencil, other.pencil, t)!,
      flutterBlue: Color.lerp(flutterBlue, other.flutterBlue, t)!,
      film: Color.lerp(film, other.film, t)!,
    );
  }
}

/// Type styles of the sheet
class SheetType {
  SheetType._();

  /// Oversized headlines
  static TextStyle display(double size, Color color) =>
      GoogleFonts.bricolageGrotesque(
        fontSize: size,
        height: 0.98,
        letterSpacing: -size * 0.025,
        fontWeight: FontWeight.w800,
        color: color,
      );

  /// Titles of frames and rows
  static TextStyle title(double size, Color color) =>
      GoogleFonts.bricolageGrotesque(
        fontSize: size,
        height: 1.15,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle body(Color color, {double size = 15}) =>
      GoogleFonts.inter(fontSize: size, height: 1.65, color: color);

  /// Edge printing: frame numbers and labels
  static TextStyle mono(Color color, {double size = 12}) =>
      GoogleFonts.spaceMono(
        fontSize: size,
        height: 1.4,
        letterSpacing: 1.2,
        color: color,
      );

  /// Handwritten grease pencil notes
  static TextStyle hand(Color color, {double size = 24}) => GoogleFonts.caveat(
    fontSize: size,
    height: 1,
    fontWeight: FontWeight.w700,
    color: color,
  );
}

extension SheetContext on BuildContext {
  SheetColors get sheet => Theme.of(this).extension<SheetColors>()!;
}

/// App theme configuration
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme =>
      _build(Brightness.light, SheetColors.light);

  static ThemeData get darkTheme => _build(Brightness.dark, SheetColors.dark);

  static ThemeData _build(Brightness brightness, SheetColors c) {
    final base = ThemeData(useMaterial3: true, brightness: brightness);

    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: c.safelight,
        brightness: brightness,
        primary: c.safelight,
        secondary: c.flutterBlue,
        surface: c.card,
        onSurface: c.ink,
      ),
      scaffoldBackgroundColor: c.paper,
      textTheme: GoogleFonts.interTextTheme(
        base.textTheme,
      ).apply(bodyColor: c.ink, displayColor: c.ink),
      iconTheme: IconThemeData(color: c.ink),
      dividerTheme: DividerThemeData(color: c.line, thickness: 1, space: 1),
      extensions: [c],
    );
  }
}
