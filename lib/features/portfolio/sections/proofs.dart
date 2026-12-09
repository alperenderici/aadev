import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:aad/core/data/events_data.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/models/certificate_model.dart';
import 'package:aad/core/models/event_model.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';

/// Certificates on a strip of slides and the community events log
class ProofsSection extends StatefulWidget {
  const ProofsSection({super.key});

  @override
  State<ProofsSection> createState() => _ProofsSectionState();
}

class _ProofsSectionState extends State<ProofsSection> {
  final ScrollController _strip = ScrollController();

  @override
  void dispose() {
    _strip.dispose();
    super.dispose();
  }

  void _advance(int direction) {
    _strip.animateTo(
      (_strip.offset + direction * 612).clamp(
        0,
        _strip.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);
    final certificates = Certificates.all;
    final events = [...EventsData.events]
      ..sort((a, b) => b.date.compareTo(a.date));

    return PageWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SheetHeading(
            label: l10n.translate('sheet_proofs_label'),
            title: l10n.certificatesTitle,
          ),
          SizedBox(
            height: 310,
            child: ListView.separated(
              controller: _strip,
              scrollDirection: Axis.horizontal,
              itemCount: certificates.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, i) => _Slide(certificates[i], index: i),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () => _advance(-1),
                icon: const Icon(Icons.arrow_back),
              ),
              IconButton(
                onPressed: () => _advance(1),
                icon: const Icon(Icons.arrow_forward),
              ),
            ],
          ),
          const SizedBox(height: 56),
          Text(
            l10n.translate('events_title'),
            style: SheetType.title(28, c.ink),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 900
                  ? 3
                  : constraints.maxWidth >= 560
                  ? 2
                  : 1;
              final width =
                  (constraints.maxWidth - 24 * (columns - 1)) / columns;
              return Wrap(
                spacing: 24,
                children: [
                  for (final event in events)
                    SizedBox(width: width, child: _EventLine(event)),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// A certificate in a cardboard slide mount
class _Slide extends StatelessWidget {
  final CertificateModel certificate;
  final int index;

  const _Slide(this.certificate, {required this.index});

  @override
  Widget build(BuildContext context) {
    final title = certificate.getTitle(
      Localizations.localeOf(context).languageCode,
    );

    return SizedBox(
      width: 290,
      child: Tilt(
        angle: index.isEven ? -0.015 : 0.015,
        builder: (context, hovered) => Material(
          color: const Color(0xFFE9E2D3),
          child: InkWell(
            onTap: () {
              AnalyticsService.logCertificateView(index);
              _show(context);
            },
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Expanded(
                    child: Image.asset(
                      certificate.imagePath,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      filterQuality: FilterQuality.high,
                      semanticLabel: title,
                    ),
                  ),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: SheetType.body(
                      SheetColors.filmBase,
                      size: 15,
                    ).copyWith(fontWeight: FontWeight.w600, height: 1.35),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _show(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            InteractiveViewer(
              child: Image.asset(
                certificate.imagePath,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton.filled(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventLine extends StatelessWidget {
  final EventModel event;

  const _EventLine(this.event);

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);

    return InkWell(
      onTap: event.url == null ? null : () => openLink(event.url!),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: c.line)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            Text(
              [
                DateFormat('MM.yyyy').format(event.date),
                event.location,
                l10n.translate(event.roleKey),
              ].nonNulls.join('  ·  '),
              style: SheetType.mono(c.faded, size: 13),
            ),
            Text(
              '${l10n.translate(event.nameKey)}'
              '${event.url == null ? '' : '  ↗'}',
              style: SheetType.title(20, c.ink),
            ),
          ],
        ),
      ),
    );
  }
}
