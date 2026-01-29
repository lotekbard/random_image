import 'package:equatable/equatable.dart';

sealed class SplashEvent extends Equatable {
  const SplashEvent();

  const factory SplashEvent.init() = Init;

  const factory SplashEvent.openPage() = OpenPage;

  @override
  List<Object> get props => [];
}

class Init extends SplashEvent {
  const Init();
}

class OpenPage extends SplashEvent {
  const OpenPage();
}
