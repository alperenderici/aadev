import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';

/// Two big doors to the side pages: the film archive and the generative art
class BeyondSection extends StatefulWidget {
  const BeyondSection({super.key});

  @override
  State<BeyondSection> createState() => _BeyondSectionState();
}

class _BeyondSectionState extends State<BeyondSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flow = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context) ? _flow.stop() : _flow.repeat();
  }

  @override
  void dispose() {
    _flow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final film = _Door(
      route: '/35mm',
      title: '35mm',
      description: l10n.translate('side_pages_film_desc'),
      background: ColoredBox(
        color: context.sheet.film,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Sprockets(height: 28), Sprockets(height: 28)],
        ),
      ),
    );
    final art = _Door(
      route: '/generative-art',
      title: 'd_art',
      description: l10n.translate('side_pages_art_desc'),
      background: RepaintBoundary(
        child: CustomPaint(painter: _FlowPainter(_flow)),
      ),
    );

    return PageWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SheetHeading(
            label: l10n.translate('sheet_beyond_label'),
            title: l10n.translate('side_pages_title'),
            note: l10n.translate('sheet_beyond_note'),
          ),
          LayoutBuilder(
            builder: (context, constraints) =>
                constraints.maxWidth < kCompactWidth
                ? Column(spacing: 20, children: [film, art])
                : Row(
                    spacing: 24,
                    children: [
                      Expanded(child: film),
                      Expanded(child: art),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _Door extends StatelessWidget {
  final String route;
  final String title;
  final String description;
  final Widget background;

  const _Door({
    required this.route,
    required this.title,
    required this.description,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Tilt(
        angle: 0,
        builder: (context, hovered) => SizedBox(
          height: 280,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              background,
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 40, 28, 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: SheetType.display(
                        64,
                        hovered ? SheetColors.filmPrint : SheetColors.filmInk,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$description  →',
                      style: SheetType.mono(SheetColors.filmInk),
                    ),
                  ],
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    AnalyticsService.logNavigation(route);
                    Navigator.of(context).pushNamed(route);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A small, cheap taste of the generative art page
class _FlowPainter extends CustomPainter {
  final Animation<double> time;

  _FlowPainter(this.time) : super(repaint: time);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF0B0A14),
    );

    final phase = time.value * math.pi * 2;
    const lines = 26;
    for (var i = 0; i < lines; i++) {
      final u = i / lines;
      final path = Path();
      for (var x = 0.0; x <= size.width + 8; x += 8) {
        final y =
            size.height * u +
            math.sin(x / 70 + phase + u * 5) * 22 +
            math.sin(x / 31 - phase * 2 + u * 11) * 7;
        x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3
          ..color = HSVColor.fromAHSV(0.55, 200 + u * 120, 0.7, 0.9).toColor(),
      );
    }
  }

  @override
  bool shouldRepaint(_FlowPainter old) => false;
}
