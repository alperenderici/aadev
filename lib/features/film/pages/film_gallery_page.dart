import 'package:flutter/material.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/features/film/data/film_rolls_data.dart';
import 'package:aad/features/film/models/film_roll.dart';
import 'package:aad/features/film/widgets/film_bar.dart';
import 'package:aad/features/film/widgets/film_image.dart';
import 'package:aad/features/film/widgets/film_theme.dart';

/// Groups the archive can be narrowed to
enum _Filter {
  all('Tümü'),
  kodak('Kodak'),
  mono('Siyah-beyaz'),
  fuji('Fujifilm'),
  unlabelled('İsimsiz');

  final String label;

  const _Filter(this.label);

  bool matches(FilmRoll roll) {
    final stock = roll.filmStock;
    final isMono =
        stock != null &&
        (stock.contains('Ilford') ||
            stock.contains('Fomapan') ||
            stock.contains('Pan '));
    return switch (this) {
      _Filter.all => true,
      _Filter.kodak => stock?.contains('Kodak') ?? false,
      _Filter.mono => isMono,
      _Filter.fuji => stock?.contains('Fuji') ?? false,
      _Filter.unlabelled => stock == null,
    };
  }
}

void _openRoll(BuildContext context, FilmRoll roll) {
  AnalyticsService.logPageView('35mm_roll_${roll.id}');
  Navigator.of(context).pushNamed('/35mm/${roll.id}');
}

/// `/35mm` — the index of the film archive, one cover per roll.
///
/// `robots.txt` keeps it out of search results; visitors reach it from the
/// home page or by typing the address.
class FilmGalleryPage extends StatefulWidget {
  const FilmGalleryPage({super.key});

  @override
  State<FilmGalleryPage> createState() => _FilmGalleryPageState();
}

class _FilmGalleryPageState extends State<FilmGalleryPage> {
  _Filter _filter = _Filter.all;

  @override
  void initState() {
    super.initState();
    AnalyticsService.logPageView('35mm_gallery');
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final gutter = filmGutter(context);
    final columns = width < 600
        ? 1
        : width < 960
        ? 2
        : 3;
    const spacing = 28.0;
    final tile = (width - gutter * 2 - spacing * (columns - 1)) / columns;
    final rolls = FilmRollsData.rolls.where(_filter.matches).toList();
    EdgeInsets side([double top = 0, double bottom = 0]) =>
        EdgeInsets.fromLTRB(gutter, top, gutter, bottom);

    return Scaffold(
      backgroundColor: FilmTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            const FilmBar(),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: side(48, 40),
                    sliver: const SliverToBoxAdapter(child: _Intro()),
                  ),
                  SliverPadding(
                    padding: side(0, 56),
                    sliver: SliverToBoxAdapter(
                      child: _Featured(roll: FilmRollsData.rolls.first),
                    ),
                  ),
                  SliverPadding(
                    padding: side(0, 28),
                    sliver: SliverToBoxAdapter(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final filter in _Filter.values)
                            FilmChip(
                              label:
                                  '${filter.label}  '
                                  '${FilmRollsData.rolls.where(filter.matches).length}',
                              selected: filter == _filter,
                              onTap: () => setState(() => _filter = filter),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: side(0, 80),
                    sliver: SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisSpacing: 44,
                        crossAxisSpacing: spacing,
                        // A 4:5 cover plus the two lines under it
                        mainAxisExtent: tile * 1.25 + 112,
                      ),
                      itemCount: rolls.length,
                      itemBuilder: (context, index) => _RollCard(
                        key: ValueKey(rolls[index].id),
                        roll: rolls[index],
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

class _Intro extends StatelessWidget {
  const _Intro();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    Widget stat(int value, String label) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$value', style: FilmTheme.display(56)),
        Text(label, style: FilmTheme.mono()),
      ],
    );

    return Wrap(
      spacing: 64,
      runSpacing: 28,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        Semantics(
          header: true,
          child: Text(
            '35mm',
            style: FilmTheme.display((width * 0.17).clamp(96, 220)),
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24,
            children: [
              Text(
                'Filmli makineyle çektiğim kareler. Her rulo; çekildiği film, '
                'kullanılan makine ve yıkandığı yerle birlikte duruyor.',
                style: FilmTheme.body(size: 17),
              ),
              Row(
                spacing: 40,
                children: [
                  stat(FilmRollsData.rolls.length, 'rulo'),
                  stat(FilmRollsData.totalFrames, 'kare'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The newest roll, as wide as the page
class _Featured extends StatefulWidget {
  final FilmRoll roll;

  const _Featured({required this.roll});

  @override
  State<_Featured> createState() => _FeaturedState();
}

class _FeaturedState extends State<_Featured> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final roll = widget.roll;
    final narrow = MediaQuery.sizeOf(context).width < 700;

    return Semantics(
      button: true,
      child: AspectRatio(
        aspectRatio: narrow ? 4 / 5 : 21 / 9,
        child: ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedScale(
                scale: _hovered ? 1.03 : 1,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                child: FilmImage(url: roll.fullUrl(roll.coverIndex)),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xD9000000)],
                  ),
                ),
              ),
              Positioned(
                left: 24,
                right: 24,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Son rulo  ·  ${roll.frameCount} kare',
                      style: FilmTheme.mono(color: FilmTheme.textPrimary),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${roll.title}  →',
                      style: FilmTheme.display(narrow ? 36 : 56),
                    ),
                  ],
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onHover: (value) => setState(() => _hovered = value),
                  onTap: () => _openRoll(context, roll),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A roll's cover. Moving the pointer across it leafs through the frames.
class _RollCard extends StatefulWidget {
  final FilmRoll roll;

  const _RollCard({super.key, required this.roll});

  @override
  State<_RollCard> createState() => _RollCardState();
}

class _RollCardState extends State<_RollCard> {
  /// Position in [_samples] under the pointer; null when not hovered
  int? _preview;

  /// A handful of frames spread over the roll, so leafing stays light
  late final List<int> _samples = () {
    final total = widget.roll.frameCount;
    final count = total < 8 ? total : 8;
    return [for (var i = 0; i < count; i++) i * total ~/ count];
  }();

  @override
  Widget build(BuildContext context) {
    final roll = widget.roll;
    final preview = _preview;
    final details = [
      roll.filmStock,
      roll.camera,
      roll.shotOn,
    ].nonNulls.join(' · ');

    return Semantics(
      button: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 4 / 5,
            child: LayoutBuilder(
              builder: (context, constraints) => MouseRegion(
                cursor: SystemMouseCursors.click,
                onHover: (event) {
                  final next =
                      (event.localPosition.dx /
                              constraints.maxWidth *
                              _samples.length)
                          .floor()
                          .clamp(0, _samples.length - 1);
                  if (next != _preview) setState(() => _preview = next);
                },
                onExit: (_) => setState(() => _preview = null),
                child: GestureDetector(
                  onTap: () => _openRoll(context, roll),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      FilmImage(url: roll.coverUrl),
                      if (preview != null)
                        Image.network(
                          roll.thumbUrl(_samples[preview]),
                          fit: BoxFit.cover,
                          gaplessPlayback: true,
                          errorBuilder: (_, _, _) => const SizedBox.shrink(),
                        ),
                      if (preview != null)
                        Positioned(
                          left: 10,
                          right: 10,
                          bottom: 10,
                          child: Row(
                            spacing: 4,
                            children: [
                              for (var i = 0; i < _samples.length; i++)
                                Expanded(
                                  child: Container(
                                    height: 3,
                                    color: Colors.white.withValues(
                                      alpha: i == preview ? 1 : 0.35,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            spacing: 10,
            children: [
              StockDot(roll.filmStock),
              Expanded(
                child: Text(
                  roll.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FilmTheme.display(30),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            [
              '${roll.frameCount} kare',
              if (details.isNotEmpty) details,
            ].join('  —  '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: FilmTheme.mono(size: 14, color: FilmTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}
