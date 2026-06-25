import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/localization/app_localization_service.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/util/logger.dart';
import 'flavors.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LogUtil.init();
  LogUtil.info('AppInit', 'Starting Renttify for flavor: ${F.name}');

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterWithStateProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: F.title,
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      builder: (context, child) {
        // Safe check for localization readiness
        final localizations = AppLocalizations.of(context);
        if (localizations == null) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Wrap child in a nested ProviderScope to override the context-free localization provider.
        return ProviderScope(
          overrides: [
            localizationServiceProvider.overrideWithValue(
              LocalizationService(localizations),
            ),
          ],
          child: child!,
        );
      },
    );
  }
}
