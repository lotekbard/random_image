import 'dart:async';

import 'package:aurora/core/data/local/random_image/model/random_image.dart';
import 'package:aurora/core/data/remote/random_image/model/random_image_dto.dart';
import 'package:aurora/core/data/result.dart';
import 'package:aurora/core/services/connectivity_service.dart';
import 'package:aurora/core/services/image_color_service.dart';
import 'package:aurora/core/use_cases/get_last_random_image_use_case.dart';
import 'package:aurora/core/use_cases/request_random_image_use_case.dart';
import 'package:aurora/core/use_cases/set_last_random_image_use_case.dart';
import 'package:aurora/features/splash/domain/splash_destination.dart';
import 'package:aurora/features/splash/presentation/bloc/splash_event.dart';
import 'package:aurora/features/splash/presentation/bloc/splash_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc(
    this._requestRandomImageUseCase,
    this._getLastRandomImageUseCase,
    this._setLastRandomImageUseCase,
    this._imageColorService,
    this._connectivityService,
  ) : super(const SplashState()) {
    on<Init>(_init);
    on<OpenPage>(_openPage);
  }

  final RequestRandomImageUseCase _requestRandomImageUseCase;
  final GetLastRandomImageUseCase _getLastRandomImageUseCase;
  final SetLastRandomImageUseCase _setLastRandomImageUseCase;
  final ImageColorService _imageColorService;
  final ConnectivityService _connectivityService;

  static const _timeout = Duration(seconds: 10);

  final _completer = Completer();

  Future<void> _init(Init event, Emitter<SplashState> emit) async {
    final hasInternet = await _connectivityService.hasInternetConnection();
    if (!hasInternet) {
      final lastImage = await _getLastRandomImageUseCase();
      if (lastImage != null) {
        emit(state.copyWith(randomImage: lastImage));
      }
      _completer.complete();
      return;
    }

    // mlot: during the splash screen, we try to load a random image with a timeout.
    // If it takes too long, we just proceed without it.
    try {
      await _loadRandomImage(emit).timeout(
        _timeout,
        onTimeout: () {
          return;
        },
      );
    } catch (e) {
      debugPrint('Error loading random image: $e');
    } finally {
      _completer.complete();
    }
  }

  Future<void> _loadRandomImage(Emitter<SplashState> emit) async {
    final lastImage = await _getLastRandomImageUseCase();
    if (lastImage != null) {
      emit(state.copyWith(randomImage: lastImage));
      return;
    }

    final result = await _requestRandomImageUseCase();
    if (result is Success<RandomImageDto> && result.value.url != null) {
      final url = result.value.url!;

      emit(state.copyWith(randomImage: RandomImage(url: url)));

      final color = await _imageColorService.getDominantColor(url);
      if (color != null) {
        emit(
          state.copyWith(
            randomImage: RandomImage(url: url, backgroundColor: color),
          ),
        );
        _setLastRandomImageUseCase(url: url, colorValue: color.toARGB32());
      }
    }
  }

  Future<void> _openPage(OpenPage event, Emitter<SplashState> emit) async {
    await _completer.future;
    emit(state.copyWith(openDestination: SplashDestination.randomImage));
  }
}
