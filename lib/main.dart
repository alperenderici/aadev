import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:url_strategy/url_strategy.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:aad/core/theme/app_theme.dart';
import 'package:aad/core/l10n/app_localizations.dart';
import 'package:aad/core/providers/theme_provider.dart';
import 'package:aad/core/providers/locale_provider.dart';
import 'package:aad/core/services/analytics_service.dart';
import 'package:aad/features/home/pages/home_page.dart';
import 'package:aad/shared/widgets/deferred_page.dart';
import 'package:aad/firebase_options.dart';

// Hidden pages: their code is only downloaded when someone opens them
import 'package:aad/features/generative_art/pages/generative_art_page.dart'
    deferred as generative_art;
import 'package:aad/features/film/film_entry.dart' deferred as film;

void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Remove the # from URLs on web
  setPathUrlStrategy();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp(
      title: 'Ali Alperen Derici',
      debugShowCheckedModeBanner: false,

      // Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode.toFlutterThemeMode(),

      // Localization
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Firebase Analytics
      navigatorObservers: [AnalyticsService.observer],

      // Routes
      initialRoute: '/',
      routes: {
        '/': (context) => const _HomeRoute(),
        '/generative-art': (context) => DeferredPage(
          load: generative_art.loadLibrary,
          builder: (context) => generative_art.GenerativeArtPage(),
        ),
        '/35mm': (context) => DeferredPage(
          load: film.loadLibrary,
          builder: (context) => film.buildFilmPage(),
        ),
      },

      // `/35mm/<roll-id>` is generated per roll so each contact sheet has its
      // own shareable address; an unknown id falls back to the archive index.
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    final name = settings.name ?? '';
    if (!name.startsWith('/35mm/')) return null;

    final rollId = name.substring('/35mm/'.length);
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (context) => DeferredPage(
        load: film.loadLibrary,
        builder: (context) => film.buildFilmPage(rollId),
      ),
    );
  }
}

/// Builds the home page only once it is on screen.
///
/// A deep link to a side page puts home underneath it without ever laying it
/// out, which text selection cannot cope with.
class _HomeRoute extends StatefulWidget {
  const _HomeRoute();

  @override
  State<_HomeRoute> createState() => _HomeRouteState();
}

class _HomeRouteState extends State<_HomeRoute> {
  bool _shown = false;

  @override
  Widget build(BuildContext context) {
    _shown = _shown || (ModalRoute.of(context)?.isCurrent ?? true);
    return _shown
        ? const SelectionArea(child: HomePage())
        : const SizedBox.shrink();
  }
}
