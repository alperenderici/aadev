import 'package:flutter/material.dart';
import 'package:aad/features/film/widgets/film_theme.dart';
import 'package:aad/shared/widgets/aad_mark.dart';

/// Side padding that centres the content of the film pages
double filmGutter(BuildContext context, {double maxWidth = 1320}) {
  final width = MediaQuery.sizeOf(context).width;
  final minimum = width < 700 ? 20.0 : 48.0;
  final centred = (width - maxWidth) / 2;
  return centred > minimum ? centred : minimum;
}

/// Top bar of the film pages: the mark, the section name and page actions
class FilmBar extends StatelessWidget {
  final List<Widget> actions;

  const FilmBar({super.key, this.actions = const []});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: filmGutter(context),
        vertical: 12,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: FilmTheme.border)),
      ),
      child: Row(
        spacing: 14,
        children: [
          const AadMark(color: FilmTheme.textPrimary),
          const SizedBox(
            height: 18,
            child: VerticalDivider(width: 1, color: FilmTheme.border),
          ),
          Text('35mm', style: FilmTheme.display(24)),
          const Spacer(),
          ...actions,
        ],
      ),
    );
  }
}

/// A square-cornered text button; filled when it is the current choice
class FilmChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const FilmChip({
    super.key,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          backgroundColor: selected ? FilmTheme.textPrimary : null,
          foregroundColor: FilmTheme.textPrimary,
          side: BorderSide(
            color: selected ? FilmTheme.textPrimary : FilmTheme.border,
          ),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        child: Text(
          label,
          style: FilmTheme.mono(
            color: selected ? FilmTheme.background : FilmTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}

/// The dot that stands for a roll's film stock
class StockDot extends StatelessWidget {
  final String? stock;
  final double size;

  const StockDot(this.stock, {super.key, this.size = 10});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: FilmTheme.stockColor(stock),
        shape: BoxShape.circle,
      ),
    );
  }
}
