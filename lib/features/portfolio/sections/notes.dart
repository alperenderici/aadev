import 'package:flutter/material.dart';
import 'package:aad/core/constants/asset_paths.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/pencil.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';

/// About me, written like notes in the margin of a print
class NotesSection extends StatelessWidget {
  const NotesSection({super.key});

  static const List<String> _notes = [
    'entrepreneur',
    'fullstack',
    'solver',
    'lead',
    'community',
    'impact',
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);

    final prints = Column(
      spacing: 24,
      children: [
        _print(context, AssetPaths.fitgoProfessional, -0.04),
        PencilNote(l10n.translate('sheet_note_stage')),
      ],
    );

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.aboutDescription, style: SheetType.title(28, c.ink)),
        const SizedBox(height: 40),
        for (final (i, id) in _notes.indexed)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: c.line)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 18,
              children: [
                Text('${i + 1}A', style: SheetType.mono(c.safelight)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.translate('about_${id}_title'),
                        style: SheetType.title(19, c.ink),
                      ),
                      Text(
                        l10n.translate('about_${id}_desc'),
                        style: SheetType.body(c.faded),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    return PageWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SheetHeading(
            label: l10n.translate('sheet_notes_label'),
            title: l10n.aboutTitle,
          ),
          LayoutBuilder(
            builder: (context, constraints) =>
                constraints.maxWidth < kCompactWidth
                ? Column(
                    spacing: 40,
                    children: [
                      SizedBox(width: 260, child: prints),
                      text,
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 64,
                    children: [
                      SizedBox(
                        width: constraints.maxWidth * 0.32,
                        child: prints,
                      ),
                      Expanded(child: text),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _print(BuildContext context, String image, double angle) {
    return Tilt(
      angle: angle,
      builder: (context, _) => Container(
        color: SheetColors.filmInk,
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 36),
        child: AspectRatio(
          aspectRatio: 3 / 4,
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            semanticLabel: '',
          ),
        ),
      ),
    );
  }
}
