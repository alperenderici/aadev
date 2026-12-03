import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The "AAD" mark in the top left corner of every page
class AadMark extends StatelessWidget {
  final Color color;

  /// Defaults to going back to the home page
  final VoidCallback? onTap;

  const AadMark({super.key, required this.color, this.onTap});

  static void _goHome(BuildContext context) {
    final navigator = Navigator.of(context);
    // Popping keeps the home page where the visitor left it
    navigator.canPop()
        ? navigator.popUntil((route) => route.isFirst)
        : navigator.pushReplacementNamed('/');
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Ali Alperen Derici, home',
      child: InkWell(
        onTap: onTap ?? () => _goHome(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: ExcludeSemantics(
            child: Text(
              'AAD',
              style: GoogleFonts.spaceMono(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
                color: color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
