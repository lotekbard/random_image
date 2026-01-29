import 'package:aurora/core/di/injectable_config.dart';
import 'package:aurora/features/random_image/presentation/random_image_page.dart';
import 'package:aurora/features/splash/domain/splash_destination.dart';
import 'package:aurora/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:aurora/features/splash/presentation/bloc/splash_event.dart';
import 'package:aurora/features/splash/presentation/bloc/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  static const routeName = '/splash';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SplashBloc>()
        ..add(const SplashEvent.init())
        ..add(const SplashEvent.openPage()),
      child: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          switch (state.openDestination) {
            case SplashDestination.randomImage:
              _openPage(
                context,
                RandomImagePage.routeName,
                RandomImageExtra(
                  randomImage: state.randomImage,
                ),
              );
            default:
              return;
          }
        },
        child: const SizedBox.shrink(),
      ),
    );
  }

  void _openPage(BuildContext context, String location, [Object? extra]) {
    FlutterNativeSplash.remove();
    context.pushReplacement(location, extra: extra);
  }
}
