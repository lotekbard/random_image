import 'package:aurora/core/data/local/random_image/model/random_image.dart';
import 'package:equatable/equatable.dart';

class RandomImageState extends Equatable {
  const RandomImageState({
    this.isLoading = false,
    this.randomImage,
    this.previousRandomImage,
    this.error,
  });

  final bool isLoading;
  final RandomImage? randomImage;
  final RandomImage? previousRandomImage;
  final String? error;

  RandomImageState copyWith({
    bool? isLoading,
    RandomImage? Function()? randomImage,
    RandomImage? Function()? previousRandomImage,
    String? Function()? error,
  }) => RandomImageState(
    isLoading: isLoading ?? this.isLoading,
    randomImage: randomImage != null ? randomImage() : this.randomImage,
    previousRandomImage: previousRandomImage != null
        ? previousRandomImage()
        : this.previousRandomImage,
    error: error != null ? error() : this.error,
  );

  RandomImageState transitionTo({required RandomImage newRandomImage}) =>
      RandomImageState(
        isLoading: isLoading,
        randomImage: newRandomImage,
        previousRandomImage: randomImage,
        error: null,
      );

  @override
  List<Object?> get props => [
    isLoading,
    randomImage,
    previousRandomImage,
    error,
  ];
}
