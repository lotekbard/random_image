import 'dart:async';

import 'package:aurora/core/analytics/analytics.dart';
import 'package:aurora/core/data/local/random_image/model/random_image.dart';
import 'package:aurora/core/data/remote/random_image/model/random_image_dto.dart';
import 'package:aurora/core/data/result.dart';
import 'package:aurora/core/services/image_color_service.dart';
import 'package:aurora/core/use_cases/request_random_image_use_case.dart';
import 'package:aurora/core/use_cases/set_last_random_image_use_case.dart';
import 'package:aurora/features/random_image/presentation/bloc/random_image_event.dart';
import 'package:aurora/features/random_image/presentation/bloc/random_image_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class RandomImageBloc extends Bloc<RandomImageEvent, RandomImageState> {
  RandomImageBloc(
    this._requestRandomImageUseCase,
    this._setLastRandomImageUseCase,
    this._imageColorService,
  ) : super(const RandomImageState()) {
    on<Init>(_init);
    on<SetupRandomImage>(_setupRandomImage);
    on<AnotherImage>(_anotherImage);
  }

  final RequestRandomImageUseCase _requestRandomImageUseCase;
  final SetLastRandomImageUseCase _setLastRandomImageUseCase;
  final ImageColorService _imageColorService;

  Future<void> _init(Init event, Emitter<RandomImageState> emit) async {
    if (event.initialRandomImage != null) {
      add(SetupRandomImage(randomImage: event.initialRandomImage!));
    } else {
      add(const AnotherImage());
    }
  }

  Future<void> _setupRandomImage(
    SetupRandomImage event,
    Emitter<RandomImageState> emit,
  ) async {
    emit(state.copyWith(randomImage: () => event.randomImage));
  }

  Future<void> _anotherImage(
    AnotherImage event,
    Emitter<RandomImageState> emit,
  ) async {
    Analytics.anotherPressed();
    emit(state.copyWith(isLoading: true));

    try {
      final result = await _requestRandomImageUseCase();
      if (result is Success<RandomImageDto> && result.value.url != null) {
        final newUrl = result.value.url!;
        final newColor = await _imageColorService.getDominantColor(newUrl);

        // mlot: we could not wait for the color to be saved and
        // emit the new image immediately (depending on UX decision)
        emit(
          state.transitionTo(
            newRandomImage: RandomImage(url: newUrl, backgroundColor: newColor),
          ),
        );

        if (newColor != null) {
          await _setLastRandomImageUseCase(
            url: newUrl,
            colorValue: newColor.toARGB32(),
          );
        }
      } else if (result is Failure<RandomImageDto>) {
        debugPrint(result.reason);
        emit(state.copyWith(isLoading: false, error: () => result.reason));
      }
    } catch (e) {
      debugPrint('Error loading another random image: $e');
      emit(state.copyWith(isLoading: false, error: () => e.toString()));
    }

    emit(state.copyWith(isLoading: false));
  }
}
