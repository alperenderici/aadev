import 'package:flutter/material.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';

/// A strip of film whose edge printing rolls past
class Ticker extends StatefulWidget {
  const Ticker({super.key});

  @override
  State<Ticker> createState() => _TickerState();
}

class _TickerState extends State<Ticker> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 30),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context)
        ? _controller.stop()
        : _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.sheet.film,
      child: Column(
        children: [
          const Sprockets(),
          SizedBox(
            height: 34,
            width: double.infinity,
            child: ClipRect(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _TickerPainter(
                    _controller,
                    SheetType.mono(SheetColors.filmPrint, size: 16),
                  ),
                ),
              ),
            ),
          ),
          const Sprockets(),
        ],
      ),
    );
  }
}

class _TickerPainter extends CustomPainter {
  final Animation<double> animation;
  final TextStyle style;

  _TickerPainter(this.animation, this.style) : super(repaint: animation);

  static const String _text =
      'FLUTTER 400  ▸  MOBILE  ▸  AI  ▸  WEB  ▸  CLOUD  ▸  '
      'FROM IDEA TO LAUNCH  ▸  ';

  @override
  void paint(Canvas canvas, Size size) {
    final painter = TextPainter(
      text: TextSpan(text: _text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();

    for (
      var x = -animation.value * painter.width;
      x < size.width;
      x += painter.width
    ) {
      painter.paint(canvas, Offset(x, (size.height - painter.height) / 2));
    }
    painter.dispose();
  }

  @override
  bool shouldRepaint(_TickerPainter old) => old.style != style;
}
