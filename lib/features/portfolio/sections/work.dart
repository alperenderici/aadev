import 'package:flutter/material.dart';
import 'package:aad/core/constants/asset_paths.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/data/work_data.dart';
import 'package:aad/features/portfolio/ui/pencil.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';

/// Lays [children] out in equal columns, as many as fit [minWidth]
class _Columns extends StatelessWidget {
  final List<Widget> children;
  final double minWidth;
  static const double spacing = 24;

  const _Columns({required this.children, required this.minWidth});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        var columns = ((constraints.maxWidth + spacing) / (minWidth + spacing))
            .floor()
            .clamp(1, children.length);
        // Avoid a lonely last item: four frames sit 4-up or 2-up, never 3+1
        if (columns > 1 && children.length % columns == 1) columns--;
        final width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: 48,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}

/// Shipped products, the one still developing, and client apps
class WorkSection extends StatelessWidget {
  const WorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PageWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SheetHeading(
            label: l10n.translate('sheet_work_label'),
            title: l10n.translate('products_title'),
            note: l10n.translate('products_subtitle'),
          ),
          _Columns(
            minWidth: 250,
            children: [
              for (final (i, work) in kProducts.indexed)
                _ProductFrame(work, index: i),
            ],
          ),
          const SizedBox(height: 80),
          const _DevelopingTray(),
          const SizedBox(height: 80),
          Text(
            l10n.translate('geo_apps_title'),
            style: SheetType.title(28, context.sheet.ink),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Text(
              l10n.translate('geo_apps_desc'),
              style: SheetType.body(context.sheet.faded, size: 16),
            ),
          ),
          const SizedBox(height: 28),
          _Columns(
            minWidth: 250,
            children: [for (final app in kClientApps) _ClientSlide(app)],
          ),
        ],
      ),
    );
  }
}

/// The links of one project
class _Links extends StatelessWidget {
  final Work work;

  const _Links(this.work);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      children: [
        for (final link in work.links)
          SheetLink(
            label: link.label,
            icon: link.icon,
            onTap: () {
              AnalyticsService.logProjectView(work.id);
              openLink(link.url);
            },
          ),
      ],
    );
  }
}

class _ProductFrame extends StatelessWidget {
  final Work work;
  final int index;

  const _ProductFrame(this.work, {required this.index});

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);
    final isWide = work.id == 'json_studio';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Tilt(
          angle: index.isEven ? -0.025 : 0.02,
          builder: (context, hovered) => FilmFrame(
            edgeLeft: work.name.toUpperCase(),
            edgeRight: '▸ ${index + 1}A',
            child: AspectRatio(
              aspectRatio: 3 / 4.4,
              child: AnimatedScale(
                scale: hovered ? 1.04 : 1,
                duration: const Duration(milliseconds: 400),
                child: Image.asset(
                  work.image,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                  width: double.infinity,
                  // The editor screenshot is wide; keep its tree in view
                  alignment: isWide ? Alignment.topLeft : Alignment.topCenter,
                  semanticLabel: work.name,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Center(child: PencilNote(l10n.translate(work.noteKey))),
        const SizedBox(height: 14),
        Text(
          l10n.translate(work.categoryKey).toUpperCase(),
          style: SheetType.mono(c.safelight, size: 11),
        ),
        const SizedBox(height: 4),
        Text(work.name, style: SheetType.title(28, c.ink)),
        const SizedBox(height: 8),
        Text(
          l10n.translate(work.descriptionKey),
          style: SheetType.body(c.faded),
        ),
        const SizedBox(height: 6),
        _Links(work),
      ],
    );
  }
}

/// The unreleased app, still coming up in the developer under the safelight
class _DevelopingTray extends StatefulWidget {
  const _DevelopingTray();

  @override
  State<_DevelopingTray> createState() => _DevelopingTrayState();
}

class _DevelopingTrayState extends State<_DevelopingTray>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller
        ..stop()
        ..value = 1;
    } else {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const red = Color(0xFFFF5A3C);

    final image = FadeTransition(
      // The latent image fades in and out as the tray rocks
      opacity: Tween<double>(begin: 0.25, end: 1).animate(_controller),
      child: Container(
        width: 150,
        height: 150,
        padding: const EdgeInsets.all(8),
        color: SheetColors.filmInk,
        child: Image.asset(
          AssetPaths.parkflickIcon,
          color: red,
          colorBlendMode: BlendMode.modulate,
          semanticLabel: 'Parkflick',
        ),
      ),
    );

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '● ${l10n.translate('building_title').toUpperCase()}',
          style: SheetType.mono(red),
        ),
        const SizedBox(height: 10),
        Text('Parkflick', style: SheetType.display(48, SheetColors.filmInk)),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            l10n.translate('exp_parkflick_desc'),
            style: SheetType.body(
              SheetColors.filmInk.withValues(alpha: 0.75),
              size: 16,
            ),
          ),
        ),
        const SizedBox(height: 16),
        PencilNote(l10n.translate('sheet_note_parkflick'), color: red),
      ],
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.9, -1),
          radius: 1.8,
          colors: [Color(0xFF5A130B), Color(0xFF160605)],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => constraints.maxWidth < 560
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 24,
                children: [image, text],
              )
            : Row(
                spacing: 40,
                children: [
                  image,
                  Expanded(child: text),
                ],
              ),
      ),
    );
  }
}

/// A mounted slide: app icon, one line and its links
class _ClientSlide extends StatelessWidget {
  final Work app;

  const _ClientSlide(this.app);

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.only(top: 18),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.ink, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(app.image, width: 56, height: 56, semanticLabel: ''),
          const SizedBox(height: 14),
          Text(app.name, style: SheetType.title(22, c.ink)),
          const SizedBox(height: 6),
          Text(
            l10n.translate(app.descriptionKey),
            style: SheetType.body(c.faded),
          ),
          const SizedBox(height: 6),
          _Links(app),
        ],
      ),
    );
  }
}
