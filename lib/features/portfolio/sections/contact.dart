import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aad/core/constants/app_constants.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/models/social_link_model.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/pencil.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';

/// Email, document requests, Upwork and social links
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);
    final width = MediaQuery.sizeOf(context).width;

    return PageWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SheetHeading(
            label: l10n.translate('sheet_contact_label'),
            title: l10n.contactTitle,
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Text(
              l10n.contactSubtitle,
              style: SheetType.title(width < kCompactWidth ? 22 : 30, c.ink),
            ),
          ),
          const SizedBox(height: 32),
          PencilMark(
            bleed: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            child: InkWell(
              onTap: _sendEmail,
              child: Text(
                AppConstants.email,
                style: SheetType.display(
                  (width * 0.05).clamp(20, 52),
                  c.safelight,
                ),
              ),
            ),
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 48,
            runSpacing: 32,
            children: [
              _request(
                context,
                title: l10n.cvDownload,
                type: 'CV',
                subjects: ('CV Request - English', 'CV Talebi - Türkçe'),
                bodies: (
                  'Hello,\n\nI would like to request your CV in English.\n\nThank you!',
                  'Merhaba,\n\nCV\'nizi Türkçe olarak talep etmek istiyorum.\n\nTeşekkürler!',
                ),
              ),
              _request(
                context,
                title: l10n.cvCoverLetter,
                type: 'CL',
                subjects: (
                  'Cover Letter Request - English',
                  'Ön Yazı Talebi - Türkçe',
                ),
                bodies: (
                  'Hello,\n\nI would like to request your cover letter in English.\n\nThank you!',
                  'Merhaba,\n\nÖn yazınızı Türkçe olarak talep etmek istiyorum.\n\nTeşekkürler!',
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  Text(
                    l10n.translate('upwork_service_title'),
                    style: SheetType.title(18, c.ink),
                  ),
                  SheetButton(
                    label: l10n.translate('upwork_service_cta'),
                    icon: FontAwesomeIcons.upwork,
                    onPressed: () => openLink(AppConstants.upworkServiceUrl),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 64),
          Divider(color: c.line),
          const SizedBox(height: 20),
          Text(l10n.socialTitle, style: SheetType.title(18, c.ink)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 24,
            runSpacing: 4,
            children: [
              for (final link in SocialLinks.all)
                SheetLink(
                  label: link.name,
                  icon: link.icon,
                  onTap: () {
                    AnalyticsService.logSocialLinkClick(link.name);
                    openLink(link.url);
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// A document is requested by email, in English or Turkish
  Widget _request(
    BuildContext context, {
    required String title,
    required String type,
    required (String, String) subjects,
    required (String, String) bodies,
  }) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);

    Widget button(String label, String code, String subject, String body) =>
        SheetButton(
          label: label,
          icon: FontAwesomeIcons.envelope,
          onPressed: () {
            AnalyticsService.logCVDownload('${type}_REQUEST_$code');
            _mail(subject, body);
          },
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text(title, style: SheetType.title(18, c.ink)),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            button(l10n.cvEnglish, 'EN', subjects.$1, bodies.$1),
            button(l10n.cvTurkish, 'TR', subjects.$2, bodies.$2),
          ],
        ),
      ],
    );
  }

  Future<void> _sendEmail() async {
    AnalyticsService.logContactAction();
    await _mail('Contact from Portfolio Website', null);
  }

  Future<void> _mail(String subject, String? body) async {
    // Built by hand: Uri(queryParameters:) would encode spaces as "+"
    final query = [
      'subject=${Uri.encodeComponent(subject)}',
      if (body != null) 'body=${Uri.encodeComponent(body)}',
    ].join('&');
    await launchUrl(
      Uri(scheme: 'mailto', path: AppConstants.email, query: query),
    );
  }
}

/// Closing line of the page
class SheetFooter extends StatelessWidget {
  const SheetFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);

    return PageWidth(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Divider(color: c.ink, thickness: 2),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 24,
            runSpacing: 8,
            children: [
              Text(
                l10n.footerCopyright,
                style: SheetType.mono(c.faded, size: 12),
              ),
              Text(
                l10n.footerBuiltWith,
                style: SheetType.mono(c.faded, size: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
