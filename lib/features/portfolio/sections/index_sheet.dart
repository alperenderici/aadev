import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:aad/core/data/experiences_data.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/models/experience_model.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/pencil.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';

/// Jobs, own products and client work, each in its own list; a row opens into
/// its details
class IndexSection extends StatefulWidget {
  const IndexSection({super.key});

  @override
  State<IndexSection> createState() => _IndexSectionState();
}

class _IndexSectionState extends State<IndexSection> {
  String? _open;

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);

    return PageWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SheetHeading(
            label: l10n.translate('sheet_index_label'),
            title: l10n.experienceTitle,
            note: l10n.translate('sheet_index_note'),
          ),
          for (final kind in ExperienceKind.values) ...[
            if (kind != ExperienceKind.values.first) const SizedBox(height: 64),
            Semantics(
              header: true,
              child: Text(
                l10n.translate('exp_group_${kind.name}'),
                style: SheetType.title(32, c.safelight),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.translate('exp_group_${kind.name}_note'),
              style: SheetType.body(c.faded, size: 16),
            ),
            const SizedBox(height: 16),
            Divider(color: c.ink, thickness: 2, height: 2),
            for (final (i, experience)
                in ExperiencesData.experiences
                    .where((e) => e.kind == kind)
                    .indexed)
              _IndexRow(
                experience: experience,
                number: i + 1,
                open: _open == experience.id,
                onTap: () => setState(() {
                  _open = _open == experience.id ? null : experience.id;
                }),
              ),
          ],
        ],
      ),
    );
  }
}

class _IndexRow extends StatefulWidget {
  final ExperienceModel experience;
  final int number;
  final bool open;
  final VoidCallback onTap;

  const _IndexRow({
    required this.experience,
    required this.number,
    required this.open,
    required this.onTap,
  });

  @override
  State<_IndexRow> createState() => _IndexRowState();
}

class _IndexRowState extends State<_IndexRow> {
  bool _hovered = false;

  ExperienceModel get experience => widget.experience;

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;

    return Container(
      decoration: BoxDecoration(
        color: widget.open || _hovered ? c.card : null,
        border: Border(bottom: BorderSide(color: c.line)),
      ),
      child: Column(
        children: [
          Semantics(
            button: true,
            expanded: widget.open,
            child: InkWell(
              onTap: widget.onTap,
              onHover: (value) => setState(() => _hovered = value),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 18,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) =>
                      _summary(context, constraints.maxWidth),
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: widget.open
                ? _details(context)
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  Widget _summary(BuildContext context, double width) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);
    final wide = width >= 700;

    final number = Text(
      widget.number.toString().padLeft(2, '0'),
      style: SheetType.mono(c.faded, size: 13),
    );
    final title = Text(
      l10n.translate(experience.titleKey),
      style: SheetType.title(wide ? 26 : 21, _hovered ? c.safelight : c.ink),
    );
    // My role for a job, the category for a project, then the dates
    final meta = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          l10n.translate(experience.labelKey),
          style: SheetType.body(c.ink, size: 16),
        ),
        if (experience.duration.isNotEmpty)
          Text(experience.duration, style: SheetType.mono(c.faded, size: 13)),
      ],
    );
    final toggle = Icon(widget.open ? Icons.remove : Icons.add, color: c.faded);

    if (!wide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          number,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [title, meta, ?_status(context)],
            ),
          ),
          toggle,
        ],
      );
    }

    return Row(
      spacing: 20,
      children: [
        SizedBox(width: 32, child: number),
        Expanded(flex: 5, child: title),
        Expanded(flex: 4, child: meta),
        SizedBox(
          width: 150,
          child: Align(
            alignment: Alignment.centerRight,
            child: _status(context),
          ),
        ),
        toggle,
      ],
    );
  }

  /// Live work is circled; a stopped project is crossed out
  Widget? _status(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);

    final String? label = experience.isOngoing
        ? l10n.translate('experience_ongoing')
        : experience.isCurrent
        ? l10n.experienceCurrent
        : experience.isStopped
        ? l10n.translate('experience_stopped')
        : null;
    if (label == null) return null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: PencilMark(
        shape: experience.isStopped ? PencilShape.strike : PencilShape.circle,
        color: experience.isStopped ? c.safelight : c.pencil,
        strokeWidth: 2,
        bleed: experience.isStopped
            ? EdgeInsets.zero
            : const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        child: Text(
          label.toUpperCase(),
          style: SheetType.mono(c.ink, size: 12),
        ),
      ),
    );
  }

  Widget _details(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);
    final images = [
      experience.companyLogo,
      experience.screenshot,
      experience.additionalScreenshot,
      ...experience.extraImages,
    ].nonNulls.toList();
    // Logos drawn for light backgrounds need a white mount
    final needsMount = const {
      'upwork',
      'fildisiatelier',
    }.contains(experience.id);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        Text(
          l10n.translate(experience.descriptionKey),
          style: SheetType.body(c.ink, size: 16),
        ),
        Text(
          experience.technologies.join('  /  '),
          style: SheetType.mono(c.faded, size: 13),
        ),
        if (experience.liveUrl != null)
          SheetLink(
            label: l10n.experienceViewProject,
            icon: FontAwesomeIcons.arrowUpRightFromSquare,
            color: c.safelight,
            onTap: () {
              AnalyticsService.logProjectView(experience.id);
              openLink(experience.liveUrl!);
            },
          ),
      ],
    );

    final gallery = Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final image in images)
          Container(
            color: needsMount ? Colors.white : null,
            padding: needsMount ? const EdgeInsets.all(12) : null,
            child: Image.asset(
              image,
              width: needsMount ? 156 : 180,
              fit: BoxFit.contain,
              semanticLabel: l10n.translate(experience.titleKey),
            ),
          ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 28),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 700 || images.isEmpty) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 20,
              children: [text, if (images.isNotEmpty) gallery],
            );
          }
          return Padding(
            padding: const EdgeInsets.only(left: 52),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 32,
              children: [
                Expanded(child: text),
                SizedBox(width: 372, child: gallery),
              ],
            ),
          );
        },
      ),
    );
  }
}
