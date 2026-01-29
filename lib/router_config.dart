import 'package:aurora/features/random_image/presentation/random_image_page.dart';
import 'package:aurora/features/splash/presentation/splash_page.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:go_router/go_router.dart';
import 'package:go_transitions/go_transitions.dart';

final routerConfig = GoRouter(
  initialLocation: SplashPage.routeName,
  routes: [
    GoRoute(
      path: SplashPage.routeName,
      builder: (_, _) => const SplashPage(),
      pageBuilder: _transition,
    ),
    GoRoute(
      path: RandomImagePage.routeName,
      builder: (_, state) =>
          RandomImagePage(extra: state.extra as RandomImageExtra),
      pageBuilder: _transition,
    ),
  ],
  observers: [
    BotToastNavigatorObserver(),
    // PosthogObserver(routeFilter: (route) => route is PageRoute),
  ],
);

final _transition = GoTransitions.cupertino.build(
  settings: const GoTransitionSettings(duration: Duration(milliseconds: 500)),
);
