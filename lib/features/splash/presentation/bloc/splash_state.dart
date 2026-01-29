import 'package:aurora/core/data/local/random_image/model/random_image.dart';
import 'package:aurora/features/splash/domain/splash_destination.dart';
import 'package:equatable/equatable.dart';

class SplashState extends Equatable {
  const SplashState({this.openDestination, this.randomImage});

  final SplashDestination? openDestination;
  final RandomImage? randomImage;

  SplashState copyWith({
    SplashDestination? openDestination,
    RandomImage? randomImage,
  }) => SplashState(
    openDestination: openDestination ?? this.openDestination,
    randomImage: randomImage ?? this.randomImage,
  );

  @override
  List<Object?> get props => [openDestination, randomImage];
}
