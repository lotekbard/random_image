import 'dart:ui' as ui;

import 'package:aurora/core/di/injectable_config.dart';
import 'package:aurora/core/l10n/codegen_loader.g.dart';
import 'package:aurora/core/theme/theme_service.dart';
import 'package:aurora/features/random_image/presentation/widgets/theme_toggle_button.dart';
import 'package:aurora/router_config.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await configureDependencies();
  await EasyLocalization.ensureInitialized();

  // mlot: we could use PostHog to see which features are used the most
  // await Posthog().setup(
  //   PostHogConfig(Env.posthogApiKey)
  //     ..debug = kDebugMode
  //     ..captureApplicationLifecycleEvents = true
  //     ..sessionReplay = false
  //     ..host = 'https://us.i.posthog.com',
  // );

  // mlot: we could use Sentry for error tracking
  // await SentryFlutter.init(
  //   (options) => options
  //     ..dsn = kDebugMode ? '' : Env.sentryDsn
  //     ..tracesSampleRate = 1.0
  //     ..profilesSampleRate = 1.0
  //     ..screenshotQuality = SentryScreenshotQuality.low
  //     ..attachScreenshot = true,
  //   appRunner: () => runApp(
  //     EasyLocalization(
  //       useOnlyLangCode: true,
  //       path: 'assets/translations',
  //       supportedLocales: [const Locale('en'), const Locale('pl')],
  //       fallbackLocale: const Locale('en'),
  //       assetLoader: const CodegenLoader(),
  //       child: const MyApp(),
  //     ),
  //   ),
  // );

  runApp(
    EasyLocalization(
      useOnlyLangCode: true,
      path: 'assets/translations',
      supportedLocales: [const Locale('en'), const Locale('pl')],
      fallbackLocale: const Locale('en'),
      assetLoader: const CodegenLoader(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    // mlot: wrapped in PostHogWidget if we would use it
    return ChangeNotifierProvider<ThemeService>(
      create: (_) => getIt<ThemeService>(),
      child: Consumer<ThemeService>(
        builder: (context, themeService, _) => Directionality(
          textDirection: ui.TextDirection.ltr,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              MaterialApp.router(
                debugShowCheckedModeBanner: false,
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                themeMode: themeService.themeMode,
                theme: ThemeData(
                  brightness: Brightness.light,
                  useMaterial3: true,
                ),
                darkTheme: ThemeData(
                  brightness: Brightness.dark,
                  useMaterial3: true,
                ),
                routerConfig: routerConfig,
                builder: (context, child) {
                  final brightness = Theme.of(context).brightness;
                  final statusBarStyle = brightness == Brightness.dark
                      ? SystemUiOverlayStyle.light
                      : SystemUiOverlayStyle.dark;

                  return AnnotatedRegion<SystemUiOverlayStyle>(
                    value: statusBarStyle,
                    child: BotToastInit()(context, child),
                  );
                },
              ),
              const ThemeToggleButton(),
            ],
          ),
        ),
      ),
    );
  }
}
