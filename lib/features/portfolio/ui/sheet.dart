import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/pencil.dart';

/// Opens an address outside the site
Future<void> openLink(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

/// Width below which layouts stack into one column
const double kCompactWidth = 760;

/// Centres page content and keeps the side margins consistent
class PageWidth extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const PageWidth({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(vertical: 72),
  });

  static double gutter(BuildContext context) =>
      MediaQuery.sizeOf(context).width < kCompactWidth ? 20 : 48;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding.add(EdgeInsets.symmetric(horizontal: gutter(context))),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}

/// Section opener: roll label, big headline and a pencil underline
class SheetHeading extends StatelessWidget {
  final String label;
  final String title;
  final String? note;

  const SheetHeading({
    super.key,
    required this.label,
    required this.title,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final compact = MediaQuery.sizeOf(context).width < kCompactWidth;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 12,
          children: [
            Text(label, style: SheetType.mono(c.safelight)),
            Expanded(child: Divider(color: c.line)),
          ],
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 28,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            PencilMark(
              shape: PencilShape.underline,
              bleed: const EdgeInsets.only(bottom: 8),
              child: Text(
                title,
                style: SheetType.display(compact ? 42 : 72, c.ink),
              ),
            ),
            if (note != null) PencilNote(note!),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

/// A row of sprocket holes
class Sprockets extends StatelessWidget {
  final double height;

  const Sprockets({super.key, this.height = 16});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _SprocketPainter(context.sheet.paper)),
    );
  }
}

class _SprocketPainter extends CustomPainter {
  final Color hole;

  const _SprocketPainter(this.hole);

  @override
  void paint(Canvas canvas, Size size) {
    const width = 9.0;
    const pitch = 18.0;
    final height = size.height * 0.5;
    final count = (size.width / pitch).floor();
    final start = (size.width - count * pitch + pitch - width) / 2;
    final paint = Paint()..color = hole.withValues(alpha: 0.9);

    for (var i = 0; i < count; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            start + i * pitch,
            (size.height - height) / 2,
            width,
            height,
          ),
          const Radius.circular(2),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_SprocketPainter old) => old.hole != hole;
}

/// A piece of film: black base, sprockets and edge printing around [child]
class FilmFrame extends StatelessWidget {
  final Widget child;
  final String edgeLeft;
  final String edgeRight;

  const FilmFrame({
    super.key,
    required this.child,
    required this.edgeLeft,
    this.edgeRight = '',
  });

  @override
  Widget build(BuildContext context) {
    final print = SheetType.mono(SheetColors.filmPrint, size: 10);

    return Container(
      color: context.sheet.film,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Sprockets(),
          child,
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    edgeLeft,
                    style: print,
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                  ),
                ),
                Text(edgeRight, style: print),
              ],
            ),
          ),
          const Sprockets(),
        ],
      ),
    );
  }
}

/// Tilts its child like a print on a table and straightens it on hover
class Tilt extends StatefulWidget {
  final Widget Function(BuildContext context, bool hovered) builder;
  final double angle;

  const Tilt({super.key, required this.builder, this.angle = 0.015});

  @override
  State<Tilt> createState() => _TiltState();
}

class _TiltState extends State<Tilt> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedRotation(
        turns: _hovered ? 0 : widget.angle / 6.2832,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        child: AnimatedScale(
          scale: _hovered ? 1.02 : 1,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          child: widget.builder(context, _hovered),
        ),
      ),
    );
  }
}

/// Square-cornered button, either solid safelight or outlined
class SheetButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool filled;

  const SheetButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final foreground = filled ? c.paper : c.ink;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: foreground,
        backgroundColor: filled ? c.safelight : Colors.transparent,
        side: BorderSide(color: filled ? c.safelight : c.ink, width: 1.5),
        shape: const RoundedRectangleBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          if (icon != null) FaIcon(icon, size: 14, color: foreground),
          Flexible(
            child: Text(
              label,
              style: SheetType.mono(
                foreground,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// Small underlined text link with an icon
class SheetLink extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  const SheetLink({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final color = this.color ?? context.sheet.ink;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            FaIcon(icon, size: 14, color: color),
            Text(
              label,
              style: SheetType.mono(color).copyWith(
                decoration: TextDecoration.underline,
                decorationColor: color.withValues(alpha: 0.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fades content up when it is first built
extension SheetEntrance on Widget {
  Widget entrance([int delayMs = 0]) => animate()
      .fadeIn(duration: 500.ms, delay: delayMs.ms)
      .slideY(begin: 0.06, end: 0, duration: 500.ms, delay: delayMs.ms);
}
