import 'package:flutter/material.dart';
import 'package:aad/features/film/data/film_rolls_data.dart';
import 'package:aad/features/film/models/film_roll.dart';
import 'package:aad/features/film/widgets/film_bar.dart';
import 'package:aad/features/film/widgets/film_image.dart';
import 'package:aad/features/film/widgets/film_lightbox.dart';
import 'package:aad/features/film/widgets/film_theme.dart';
import 'package:aad/features/film/widgets/masonry_grid.dart';

/// `/35mm/<id>` — one roll: its label, then the frames either hung as a wall or
/// one after another at full width.
class FilmRollPage extends StatefulWidget {
  final FilmRoll roll;

  const FilmRollPage({super.key, required this.roll});

  @override
  State<FilmRollPage> createState() => _FilmRollPageState();
}

class _FilmRollPageState extends State<FilmRollPage> {
  bool _oneByOne = false;

  FilmRoll get roll => widget.roll;

  void _open(int index) =>
      FilmLightbox.show(context, roll: roll, initialIndex: index);

  void _back() {
    final navigator = Navigator.of(context);
    navigator.canPop()
        ? navigator.pop()
        : navigator.pushReplacementNamed('/35mm');
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final gutter = filmGutter(context);
    final narrow = width < 700;
    final columns = width < 600
        ? 2
        : width < 1000
        ? 3
        : 4;
    const rolls = FilmRollsData.rolls;
    final position = rolls.indexWhere((r) => r.id == roll.id);

    return Scaffold(
      backgroundColor: FilmTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            FilmBar(
              actions: [
                if (narrow)
                  IconButton(
                    tooltip: 'Tüm rulolar',
                    onPressed: _back,
                    icon: const Icon(
                      Icons.grid_view,
                      color: FilmTheme.textPrimary,
                    ),
                  )
                else
                  FilmChip(label: '← Tüm rulolar', onTap: _back),
              ],
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(gutter, 48, gutter, 32),
                    sliver: SliverToBoxAdapter(
                      child: _RollLabel(
                        roll: roll,
                        position: position,
                        total: rolls.length,
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(gutter, 0, gutter, 24),
                    sliver: SliverToBoxAdapter(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilmChip(
                            label: 'Duvar',
                            selected: !_oneByOne,
                            onTap: () => setState(() => _oneByOne = false),
                          ),
                          FilmChip(
                            label: 'Tek tek',
                            selected: _oneByOne,
                            onTap: () => setState(() => _oneByOne = true),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(
                      horizontal: _oneByOne
                          ? filmGutter(context, maxWidth: 900)
                          : gutter,
                    ),
                    sliver: _oneByOne
                        ? SliverList.separated(
                            itemCount: roll.frameCount,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 40),
                            itemBuilder: (context, index) => _LargeFrame(
                              roll: roll,
                              index: index,
                              onTap: () => _open(index),
                            ),
                          )
                        : SliverToBoxAdapter(
                            child: MasonryGrid(
                              columnCount: columns,
                              spacing: narrow ? 8 : 16,
                              aspectRatios: List.generate(
                                roll.frameCount,
                                roll.aspectRatio,
                              ),
                              itemBuilder: (context, index) => _FrameTile(
                                roll: roll,
                                index: index,
                                onTap: () => _open(index),
                              ),
                            ),
                          ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(gutter, 72, gutter, 72),
                    sliver: SliverToBoxAdapter(
                      child: _Neighbours(
                        previous:
                            rolls[(position - 1 + rolls.length) % rolls.length],
                        next: rolls[(position + 1) % rolls.length],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Title on the left, the catalogue entry on the right
class _RollLabel extends StatelessWidget {
  final FilmRoll roll;
  final int position;
  final int total;

  const _RollLabel({
    required this.roll,
    required this.position,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    final entries = [
      ('Film', roll.filmStock),
      ('Makine', roll.camera),
      ('Çekim', roll.shotOn),
      ('Yıkama', roll.developedAt),
      ('Yıkama tarihi', roll.developedOn),
      ('Tarama', roll.scannedAt),
      ('Kare', '${roll.frameCount}'),
    ].where((entry) => entry.$2 != null).toList();

    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        Row(
          spacing: 10,
          children: [
            StockDot(roll.filmStock, size: 12),
            Text(
              'Rulo ${position + 1} / $total',
              style: FilmTheme.mono(color: FilmTheme.textSecondary),
            ),
          ],
        ),
        Semantics(
          header: true,
          child: Text(
            roll.title,
            style: FilmTheme.display((width * 0.07).clamp(44, 96)),
          ),
        ),
        if (roll.notes != null)
          Text(roll.notes!, style: FilmTheme.body(size: 17)),
        if (!roll.hasMetadata)
          Text('Bu rulonun künyesi henüz girilmedi.', style: FilmTheme.body()),
      ],
    );

    final catalogue = Column(
      children: [
        for (final (label, value) in entries)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: FilmTheme.border)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                SizedBox(
                  width: 120,
                  child: Text(label, style: FilmTheme.mono()),
                ),
                Expanded(
                  child: Text(
                    value!,
                    style: FilmTheme.body(color: FilmTheme.textPrimary),
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    if (width < 900) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 28,
        children: [title, catalogue],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 64,
      children: [
        Expanded(child: title),
        SizedBox(width: 400, child: catalogue),
      ],
    );
  }
}

class _FrameTile extends StatefulWidget {
  final FilmRoll roll;
  final int index;
  final VoidCallback onTap;

  const _FrameTile({
    required this.roll,
    required this.index,
    required this.onTap,
  });

  @override
  State<_FrameTile> createState() => _FrameTileState();
}

class _FrameTileState extends State<_FrameTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final number = widget.index + 1;

    return Semantics(
      button: true,
      label: 'Kare $number',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedScale(
                  scale: _hovered ? 1.04 : 1,
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOut,
                  child: FilmImage(url: widget.roll.thumbUrl(widget.index)),
                ),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 160),
                  opacity: _hovered ? 1 : 0,
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      color: Colors.black.withValues(alpha: 0.65),
                      child: Text(
                        '$number'.padLeft(2, '0'),
                        style: FilmTheme.mono(color: FilmTheme.textPrimary),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One frame at reading width, numbered underneath
class _LargeFrame extends StatelessWidget {
  final FilmRoll roll;
  final int index;
  final VoidCallback onTap;

  const _LargeFrame({
    required this.roll,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final portrait = !roll.isLandscape(index);

    return Column(
      spacing: 8,
      children: [
        ConstrainedBox(
          // A portrait frame at full width would be taller than the screen
          constraints: BoxConstraints(maxWidth: portrait ? 540 : 900),
          child: AspectRatio(
            aspectRatio: roll.aspectRatio(index),
            child: InkWell(
              onTap: onTap,
              child: FilmImage(url: roll.fullUrl(index)),
            ),
          ),
        ),
        Text('${index + 1}'.padLeft(2, '0'), style: FilmTheme.mono()),
      ],
    );
  }
}

class _Neighbours extends StatelessWidget {
  final FilmRoll previous;
  final FilmRoll next;

  const _Neighbours({required this.previous, required this.next});

  @override
  Widget build(BuildContext context) {
    Widget link(FilmRoll roll, String label) => InkWell(
      onTap: () =>
          Navigator.of(context).pushReplacementNamed('/35mm/${roll.id}'),
      child: Container(
        padding: const EdgeInsets.only(top: 18, bottom: 8),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: FilmTheme.textPrimary)),
        ),
        child: Row(
          spacing: 18,
          children: [
            SizedBox(
              width: 84,
              height: 104,
              child: FilmImage(url: roll.coverUrl),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Text(label, style: FilmTheme.mono()),
                  Text(roll.title, style: FilmTheme.display(30)),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final left = link(previous, '← Önceki rulo');
    final right = link(next, 'Sonraki rulo →');
    return MediaQuery.sizeOf(context).width < 700
        ? Column(spacing: 20, children: [left, right])
        : Row(
            spacing: 28,
            children: [
              Expanded(child: left),
              Expanded(child: right),
            ],
          );
  }
}
