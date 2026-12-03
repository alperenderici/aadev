import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/providers/locale_provider.dart';
import 'package:aad/core/providers/theme_provider.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/features/portfolio/ui/sheet.dart';
import 'package:aad/shared/widgets/aad_mark.dart';

/// Sections reachable from the bar, in page order
const List<String> kSheetSections = [
  'work',
  'index',
  'notes',
  'proofs',
  'contact',
];

/// Film leader across the top: logo, frame numbers and toggles
class TopBar extends ConsumerWidget {
  final ValueChanged<String> onNavigate;

  /// Back to the top of the page
  final VoidCallback onHome;

  /// Scroll position from 0 to 1, shown as the film advancing
  final ValueListenable<double> progress;

  const TopBar({
    super.key,
    required this.onNavigate,
    required this.onHome,
    required this.progress,
  });

  static const int _frames = 36;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sheet;
    final l10n = AppLocalizations.of(context);
    final compact = MediaQuery.sizeOf(context).width < 980;
    final isDark = ref.watch(themeModeProvider) == ThemeModeEnum.dark;
    final language = ref.watch(localeProvider).languageCode;

    return Material(
      color: c.paper,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: PageWidth.gutter(context),
              vertical: 12,
            ),
            child: Row(
              children: [
                AadMark(color: c.safelight, onTap: onHome),
                const SizedBox(width: 16),
                if (!compact)
                  ValueListenableBuilder<double>(
                    valueListenable: progress,
                    builder: (context, value, _) {
                      final frame = 1 + (value * (_frames - 1)).round();
                      return Text(
                        '▸ ${frame.toString().padLeft(2, '0')}/$_frames',
                        style: SheetType.mono(c.faded, size: 11),
                      );
                    },
                  ),
                const Spacer(),
                if (!compact)
                  for (final (i, id) in kSheetSections.indexed)
                    TextButton(
                      onPressed: () => onNavigate(id),
                      style: TextButton.styleFrom(
                        foregroundColor: c.ink,
                        shape: const RoundedRectangleBorder(),
                      ),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '0${i + 1} ',
                              style: SheetType.mono(c.faded, size: 10),
                            ),
                            TextSpan(
                              text: l10n.translate('sheet_nav_$id'),
                              style: SheetType.mono(c.ink),
                            ),
                          ],
                        ),
                      ),
                    ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: l10n.translate(
                    isDark ? 'theme_light' : 'theme_dark',
                  ),
                  icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                  onPressed: () {
                    ref.read(themeModeProvider.notifier).toggle();
                    AnalyticsService.logThemeChange(isDark ? 'light' : 'dark');
                  },
                ),
                TextButton(
                  onPressed: () {
                    ref.read(localeProvider.notifier).toggle();
                    AnalyticsService.logLanguageChange(
                      language == 'en' ? 'tr' : 'en',
                    );
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: c.ink,
                    shape: const RoundedRectangleBorder(),
                    minimumSize: const Size(44, 40),
                  ),
                  child: Text(
                    language == 'en' ? 'TR' : 'EN',
                    style: SheetType.mono(c.ink),
                  ),
                ),
                if (compact)
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.menu),
                    color: c.card,
                    onSelected: onNavigate,
                    itemBuilder: (context) => [
                      for (final id in kSheetSections)
                        PopupMenuItem(
                          value: id,
                          child: Text(
                            l10n.translate('sheet_nav_$id'),
                            style: SheetType.mono(c.ink),
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),
          // The exposed part of the roll
          ValueListenableBuilder<double>(
            valueListenable: progress,
            builder: (context, value, _) => LinearProgressIndicator(
              value: value,
              minHeight: 2,
              backgroundColor: c.line,
              color: c.safelight,
            ),
          ),
        ],
      ),
    );
  }
}
