import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aad/core/constants/app_constants.dart';
import 'package:aad/core/constants/asset_paths.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/shared/widgets/responsive_section.dart';
import 'package:aad/shared/widgets/section_title.dart';

/// Bento-style showcase of the products I build and publish
class FeaturedProductsSection extends StatelessWidget {
  const FeaturedProductsSection({super.key});

  static const double _gap = AppConstants.spacingL;
  static const double _tileHeight = 540;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final mixory = _Product(
      id: 'mixory',
      name: 'Mixory',
      category: l10n.translate('product_mixory_category'),
      description: l10n.translate('product_mixory_desc'),
      accent: const Color(0xFF7C5CFF),
      image: AssetPaths.productMixory,
      links: const [
        _Link.appStore(
          'https://apps.apple.com/us/app/mixory-pro-audio-mixer/id6810612907',
        ),
        _Link.website('https://mixory-app.web.app/'),
      ],
    );
    final analogBuddy = _Product(
      id: 'analog_buddy',
      name: 'Analog Buddy',
      category: l10n.translate('product_analog_category'),
      description: l10n.translate('product_analog_desc'),
      accent: const Color(0xFFF4592B),
      image: AssetPaths.productAnalogBuddy,
      links: const [
        _Link.appStore('https://apps.apple.com/app/id6760268456'),
        _Link.googlePlay(
          'https://play.google.com/store/apps/details?id=com.alperenderici.analogBuddy',
        ),
        _Link.website('https://analogbuddy.com/'),
      ],
    );
    final rembetika = _Product(
      id: 'rembetika',
      name: 'Rembetika',
      category: l10n.translate('product_rembetika_category'),
      description: l10n.translate('product_rembetika_desc'),
      accent: const Color(0xFFE5B800),
      image: AssetPaths.productRembetika,
      links: const [
        _Link.appStore('https://apps.apple.com/us/app/rembetika/id6762800032'),
        _Link.googlePlay(
          'https://play.google.com/store/apps/details?id=com.alperenderici.rembetika',
        ),
        _Link.website('https://rembetikaapp.com/'),
      ],
    );
    final jsonStudio = _Product(
      id: 'json_studio',
      name: 'json_studio',
      category: l10n.translate('product_json_category'),
      description: l10n.translate('product_json_desc'),
      accent: AppTheme.flutterBlueDark,
      image: AssetPaths.productJsonStudio,
      links: const [
        _Link(
          'pub.dev',
          'https://pub.dev/packages/json_studio',
          FontAwesomeIcons.cube,
        ),
        _Link(
          'GitHub',
          'https://github.com/alperenderici/json_studio',
          FontAwesomeIcons.github,
        ),
      ],
    );

    final geoApps = [
      _Product(
        id: 'wellnow',
        name: 'WellNow',
        description: l10n.translate('geo_wellnow_desc'),
        image: AssetPaths.geoWellNow,
        links: const [
          _Link.appStore('https://apps.apple.com/us/app/wellnow/id6755144384'),
          _Link.googlePlay(
            'https://play.google.com/store/apps/details?id=app.geo.wellnow',
          ),
          _Link.website('https://www.wellnowapp.com'),
        ],
      ),
      _Product(
        id: 'party_wizard',
        name: 'Party Wizard',
        description: l10n.translate('geo_party_desc'),
        image: AssetPaths.geoPartyWizard,
        links: const [
          _Link.appStore(
            'https://apps.apple.com/us/app/party-wizard/id6761276992',
          ),
          _Link.googlePlay(
            'https://play.google.com/store/apps/details?id=com.app.partyPlanner',
          ),
          _Link.website('https://partywizard.app/'),
        ],
      ),
      _Product(
        id: 'pink_point',
        name: 'Pink Point Studio',
        description: l10n.translate('geo_pink_desc'),
        image: AssetPaths.geoPinkPoint,
        links: const [
          _Link.appStore(
            'https://apps.apple.com/us/app/pink-point-studio/id6794421701',
          ),
          _Link.googlePlay(
            'https://play.google.com/store/apps/details?id=com.geosportsgroup.pinkpoint.pink_point_studio',
          ),
          _Link.website('https://www.pinkpointstudio.com/'),
        ],
      ),
      _Product(
        id: 'wou',
        name: 'WOU',
        description: l10n.translate('geo_wou_desc'),
        image: AssetPaths.geoWou,
        links: const [
          _Link.appStore('https://apps.apple.com/tr/app/wou/id6818295409'),
          _Link.googlePlay(
            'https://play.google.com/store/apps/details?id=com.wougym.app',
          ),
          _Link.website('https://wougym.com/'),
        ],
      ),
    ];

    return ResponsiveSection(
      child: Column(
        children: [
          SectionTitle(
            title: l10n.translate('products_title'),
            subtitle: l10n.translate('products_subtitle'),
          ),
          const SizedBox(height: AppConstants.spacingXXL),
          LayoutBuilder(
            builder: (context, constraints) {
              // Two uneven rows when there is room, otherwise one column
              if (constraints.maxWidth >= 800) {
                return Column(
                  children: [
                    _row(
                      _ProductTile(mixory, layout: _TileLayout.side),
                      3,
                      _ProductTile(analogBuddy),
                      2,
                    ),
                    const SizedBox(height: _gap),
                    _row(
                      _ProductTile(rembetika),
                      2,
                      _ProductTile(jsonStudio, layout: _TileLayout.landscape),
                      3,
                    ),
                  ],
                );
              }
              return Column(
                spacing: _gap,
                children: [
                  for (final product in [mixory, analogBuddy, rembetika])
                    SizedBox(height: _tileHeight, child: _ProductTile(product)),
                  SizedBox(
                    height: 440,
                    child: _ProductTile(
                      jsonStudio,
                      layout: _TileLayout.landscape,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: AppConstants.spacingXXL),
          Text(
            l10n.translate('building_title'),
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppConstants.spacingL),
          _AppRow(
            _Product(
              id: 'parkflick',
              name: 'Parkflick',
              description: l10n.translate('exp_parkflick_desc'),
              image: AssetPaths.parkflickIcon,
              // Not released yet, so there is nothing to link to
              links: const [],
            ),
          ),
          const SizedBox(height: AppConstants.spacingXXL),
          Text(
            l10n.translate('geo_apps_title'),
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppConstants.spacingL),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 800 ? 2 : 1;
              final width =
                  (constraints.maxWidth - _gap * (columns - 1)) / columns;
              return Wrap(
                spacing: _gap,
                runSpacing: _gap,
                children: [
                  for (final app in geoApps)
                    SizedBox(width: width, child: _AppRow(app)),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _row(Widget left, int leftFlex, Widget right, int rightFlex) {
    return SizedBox(
      height: _tileHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _gap,
        children: [
          Expanded(flex: leftFlex, child: left),
          Expanded(flex: rightFlex, child: right),
        ],
      ),
    );
  }
}

class _Product {
  final String id;
  final String name;
  final String category;
  final String description;
  final Color accent;
  final String image;
  final List<_Link> links;

  const _Product({
    required this.id,
    required this.name,
    this.category = '',
    required this.description,
    this.accent = Colors.transparent,
    required this.image,
    required this.links,
  });
}

class _Link {
  final String label;
  final String url;
  final IconData icon;

  const _Link(this.label, this.url, this.icon);

  const _Link.appStore(String url)
    : this('App Store', url, FontAwesomeIcons.apple);

  const _Link.googlePlay(String url)
    : this('Google Play', url, FontAwesomeIcons.googlePlay);

  const _Link.website(String url)
    : this('Web', url, FontAwesomeIcons.arrowUpRightFromSquare);
}

enum _TileLayout {
  /// Text on top, phone screenshot peeking from the bottom
  portrait,

  /// Text on the left, whole phone screenshot on the right
  side,

  /// Text on top, wide screenshot at the bottom
  landscape,
}

class _ProductTile extends StatelessWidget {
  final _Product product;
  final _TileLayout layout;

  const _ProductTile(this.product, {this.layout = _TileLayout.portrait});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surface;

    return Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: product.accent.withValues(alpha: 0.35)),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.alphaBlend(
                  product.accent.withValues(alpha: 0.22),
                  surface,
                ),
                surface,
              ],
            ),
          ),
          child: switch (layout) {
            _TileLayout.side => _side(theme),
            _TileLayout.portrait => _stacked(theme, imageWidth: 260),
            _TileLayout.landscape => _stacked(theme, imageWidth: 640),
          },
        )
        .animate()
        .fadeIn(duration: AppConstants.mediumAnimation)
        .slideY(begin: 0.05, end: 0);
  }

  Widget _stacked(ThemeData theme, {required double imageWidth}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppConstants.spacingL),
          child: _details(theme),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingL,
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: imageWidth),
                child: _screenshot(
                  const BorderRadius.vertical(top: Radius.circular(16)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _side(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.spacingL),
      child: Row(
        spacing: AppConstants.spacingL,
        children: [
          Expanded(child: _details(theme)),
          // Store screenshots are 460 x 1000
          AspectRatio(
            aspectRatio: 0.46,
            child: _screenshot(BorderRadius.circular(16)),
          ),
        ],
      ),
    );
  }

  Widget _screenshot(BorderRadius radius) {
    return ClipRRect(
      borderRadius: radius,
      child: Image.asset(
        product.image,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        // Wide editor shots crop from the right so the tree stays readable
        alignment: layout == _TileLayout.landscape
            ? Alignment.topLeft
            : Alignment.topCenter,
        semanticLabel: product.name,
      ),
    );
  }

  Widget _details(ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: product.accent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppConstants.spacingS),
            Flexible(
              child: Text(
                product.category,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.textTheme.bodySmall?.color,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spacingS),
        Text(
          product.name,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConstants.spacingS),
        Text(
          product.description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.textTheme.bodySmall?.color,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppConstants.spacingM),
        Wrap(
          spacing: AppConstants.spacingS,
          runSpacing: AppConstants.spacingS,
          children: [
            for (final link in product.links) _LinkButton(product.id, link),
          ],
        ),
      ],
    );
  }
}

/// Compact entry: app icon, one line about it and its links
class _AppRow extends StatelessWidget {
  final _Product app;

  const _AppRow(this.app);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingL),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppConstants.spacingM,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              app.image,
              width: 56,
              height: 56,
              semanticLabel: app.name,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppConstants.spacingS,
              children: [
                Text(
                  app.name,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  app.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.textTheme.bodySmall?.color,
                  ),
                ),
                if (app.links.isNotEmpty)
                  Wrap(
                    spacing: AppConstants.spacingS,
                    runSpacing: AppConstants.spacingS,
                    children: [
                      for (final link in app.links) _LinkButton(app.id, link),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LinkButton extends StatelessWidget {
  final String projectId;
  final _Link link;

  const _LinkButton(this.projectId, this.link);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return OutlinedButton.icon(
      onPressed: _open,
      icon: FaIcon(link.icon, size: 14),
      label: Text(link.label),
      style: OutlinedButton.styleFrom(
        foregroundColor: theme.textTheme.bodyLarge?.color,
        side: BorderSide(color: theme.dividerColor),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        shape: const StadiumBorder(),
      ),
    );
  }

  Future<void> _open() async {
    AnalyticsService.logProjectView(projectId);

    final uri = Uri.parse(link.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
