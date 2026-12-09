import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:aad/core/constants/asset_paths.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/pencil.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';

/// Opening frame: the name, what I do, and a marked-up portrait
class SheetHero extends StatelessWidget {
  final VoidCallback onWork;
  final VoidCallback onContact;

  const SheetHero({super.key, required this.onWork, required this.onContact});

  @override
  Widget build(BuildContext context) {
    return PageWidth(
      padding: const EdgeInsets.only(top: 48, bottom: 72),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width < kCompactWidth) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 40,
              children: [
                const Center(child: _Portrait(width: 210)),
                _text(context, nameSize: (width * 0.17).clamp(48, 96)),
              ],
            );
          }
          return Row(
            spacing: 40,
            children: [
              Expanded(
                child: _text(context, nameSize: (width * 0.105).clamp(64, 124)),
              ),
              _Portrait(width: (width * 0.3).clamp(240, 350)),
            ],
          );
        },
      ),
    );
  }

  Widget _text(BuildContext context, {required double nameSize}) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.translate('sheet_hero_kicker'),
          style: SheetType.mono(c.faded),
        ).entrance(),
        const SizedBox(height: 16),
        Semantics(
          header: true,
          child: Text(
            'Ali Alperen\nDerici',
            style: SheetType.display(nameSize, c.safelight),
          ),
        ).entrance(80),
        const SizedBox(height: 24),
        Text(
          l10n.heroTitle,
          style: SheetType.title(nameSize < 64 ? 22 : 30, c.ink),
        ).entrance(160),
        const SizedBox(height: 16),
        const _FocusTags().entrance(220),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            l10n.heroSubtitle,
            style: SheetType.body(c.faded, size: 17),
          ),
        ).entrance(280),
        const SizedBox(height: 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SheetButton(
              label: l10n.heroCtaProducts,
              icon: FontAwesomeIcons.arrowDown,
              filled: true,
              onPressed: onWork,
            ),
            SheetButton(
              label: l10n.heroCtaContact,
              icon: FontAwesomeIcons.envelope,
              onPressed: onContact,
            ),
          ],
        ).entrance(340),
      ],
    );
  }
}

class _FocusTags extends StatelessWidget {
  const _FocusTags();

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final narrow = MediaQuery.sizeOf(context).width < 430;

    Widget tag(String label, {Color? accent, Widget? leading}) => Hoverable(
      builder: (context, hovered) {
        final tone = hovered ? hoverSwap(c, accent ?? c.ink) : accent;
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: narrow ? 8 : 12,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: tone?.withValues(alpha: 0.14),
            border: Border.all(color: tone ?? c.line, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 7,
            children: [
              ?leading,
              Text(
                label,
                style: SheetType.mono(tone ?? c.ink).copyWith(
                  fontWeight: accent == null
                      ? FontWeight.w400
                      : FontWeight.w700,
                ),
              ),
            ],
          ),
        );
      },
    );

    return Wrap(
      spacing: narrow ? 6 : 8,
      runSpacing: 8,
      children: [
        tag(
          'Flutter',
          accent: c.flutterBlue,
          leading: const FlutterLogo(size: 14),
        ),
        tag('Mobile'),
        tag('AI'),
        tag('Web'),
        tag('Cloud'),
      ],
    );
  }
}

class _Portrait extends StatelessWidget {
  final double width;

  const _Portrait({required this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 18,
        children: [
          Tilt(
            angle: 0.045,
            builder: (context, _) => FilmFrame(
              edgeLeft: 'AAD 400 · İZMİR',
              edgeRight: '▸ 24A',
              child: AspectRatio(
                aspectRatio: 4 / 5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Slightly enlarged to trim the photo's light edge rows
                    ClipRect(
                      child: Transform.scale(
                        scale: 1.02,
                        child: Image.asset(
                          AssetPaths.profilePhoto,
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high,
                          semanticLabel: 'Ali Alperen Derici',
                        ),
                      ),
                    ),
                    // Circled the way a keeper is on a contact sheet
                    const Align(
                      alignment: Alignment(0.05, -0.2),
                      child: FractionallySizedBox(
                        widthFactor: 0.86,
                        // 4:5 frame, so 0.688 of the height is a true circle
                        heightFactor: 0.688,
                        child: PencilMark(
                          strokeWidth: 4,
                          bleed: EdgeInsets.zero,
                          child: SizedBox.expand(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          PencilNote(l10n.translate('sheet_hero_note'), size: 28),
        ],
      ),
    ).entrance(200);
  }
}
