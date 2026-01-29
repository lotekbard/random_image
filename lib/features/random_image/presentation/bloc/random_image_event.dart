import 'package:aurora/core/data/local/random_image/model/random_image.dart';
import 'package:equatable/equatable.dart';

sealed class RandomImageEvent extends Equatable {
  const RandomImageEvent();

  const factory RandomImageEvent.init({
    required RandomImage? initialRandomImage,
  }) = Init;

  const factory RandomImageEvent.setupRandomImage({
    required RandomImage randomImage,
  }) = SetupRandomImage;

  const factory RandomImageEvent.anotherImage() = AnotherImage;

  @override
  List<Object?> get props => [];
}

class Init extends RandomImageEvent {
  const Init({required this.initialRandomImage});

  final RandomImage? initialRandomImage;

  @override
  List<Object?> get props => [initialRandomImage];
}

class SetupRandomImage extends RandomImageEvent {
  const SetupRandomImage({required this.randomImage});

  final RandomImage randomImage;

  @override
  List<Object?> get props => [randomImage];
}

class AnotherImage extends RandomImageEvent {
  const AnotherImage();
}
