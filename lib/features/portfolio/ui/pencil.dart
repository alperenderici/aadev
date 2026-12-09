import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:aad/core/theme/app_theme.dart';

/// Shapes a photographer scribbles on a contact sheet
enum PencilShape {
  /// "This is the one"
  circle,

  /// Emphasis under a word
  underline,

  /// "Not this one"
  strike,
}

/// Draws a grease pencil mark over [child] the first time it scrolls into view
class PencilMark extends StatefulWidget {
  final Widget child;
  final PencilShape shape;
  final Color? color;
  final double strokeWidth;

  /// How far the mark reaches outside the child
  final EdgeInsets bleed;

  const PencilMark({
    super.key,
    required this.child,
    this.shape = PencilShape.circle,
    this.color,
    this.strokeWidth = 3,
    this.bleed = const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
  });

  @override
  State<PencilMark> createState() => _PencilMarkState();
}

class _PencilMarkState extends State<PencilMark>
    with SingleTickerProviderStateMixin {
  final Key _visibilityKey = UniqueKey();
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onVisibility(VisibilityInfo info) {
    if (!mounted || info.visibleFraction < 0.6) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_controller.isDismissed) {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _visibilityKey,
      onVisibilityChanged: _onVisibility,
      child: CustomPaint(
        foregroundPainter: _PencilPainter(
          progress: _controller,
          shape: widget.shape,
          color: widget.color ?? context.sheet.pencil,
          strokeWidth: widget.strokeWidth,
          bleed: widget.bleed,
        ),
        child: widget.child,
      ),
    );
  }
}

class _PencilPainter extends CustomPainter {
  final Animation<double> progress;
  final PencilShape shape;
  final Color color;
  final double strokeWidth;
  final EdgeInsets bleed;

  _PencilPainter({
    required this.progress,
    required this.shape,
    required this.color,
    required this.strokeWidth,
    required this.bleed,
  }) : super(repaint: progress);

  @override
  void paint(Canvas canvas, Size size) {
    final t = Curves.easeInOut.transform(progress.value);
    if (t == 0) return;

    final rect = bleed.inflateRect(Offset.zero & size);
    final full = switch (shape) {
      PencilShape.circle => _circle(rect),
      PencilShape.underline => _underline(rect),
      PencilShape.strike => _strike(rect),
    };

    // Two slightly offset passes give the waxy, uneven grease pencil look
    for (final pass in [(Offset.zero, 0.85), (const Offset(1.2, 0.9), 0.45)]) {
      final paint = Paint()
        ..color = color.withValues(alpha: pass.$2)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth;
      for (final metric in full.computeMetrics()) {
        canvas.drawPath(
          metric.extractPath(0, metric.length * t).shift(pass.$1),
          paint,
        );
      }
    }
  }

  /// A hand-drawn loop that overshoots its own start
  Path _circle(Rect r) {
    final path = Path();
    const steps = 90;
    for (var i = 0; i <= steps; i++) {
      final u = i / steps;
      final angle = -math.pi * 0.85 + u * math.pi * 2.18;
      final wobble = 1 + 0.012 * math.sin(angle * 3) + 0.04 * (u - 0.5);
      final point = Offset(
        r.center.dx + math.cos(angle) * r.width / 2 * wobble,
        r.center.dy + math.sin(angle) * r.height / 2 * wobble,
      );
      i == 0
          ? path.moveTo(point.dx, point.dy)
          : path.lineTo(point.dx, point.dy);
    }
    return path;
  }

  Path _underline(Rect r) => Path()
    ..moveTo(r.left, r.bottom - 2)
    ..quadraticBezierTo(r.center.dx, r.bottom - 9, r.right, r.bottom - 4)
    ..quadraticBezierTo(
      r.center.dx,
      r.bottom,
      r.left + r.width * 0.18,
      r.bottom + 2,
    );

  Path _strike(Rect r) => Path()
    ..moveTo(r.left, r.bottom)
    ..lineTo(r.right, r.top)
    ..moveTo(r.left, r.top)
    ..lineTo(r.right, r.bottom);

  @override
  bool shouldRepaint(_PencilPainter old) =>
      old.color != color || old.shape != shape;
}

/// A short handwritten remark in the margin
class PencilNote extends StatelessWidget {
  final String text;
  final double size;
  final double angle;
  final Color? color;

  const PencilNote(
    this.text, {
    super.key,
    this.size = 26,
    this.angle = -0.05,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: Text(
        text,
        style: SheetType.hand(color ?? context.sheet.pencil, size: size),
      ),
    );
  }
}
