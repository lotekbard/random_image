import 'dart:ui';

import 'package:aurora/core/data/local/random_image/model/random_image.dart';
import 'package:aurora/core/shared_preferences/shared_preferences_data_source.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetLastRandomImageUseCase {
  const GetLastRandomImageUseCase(this._sharedPreferencesRepository);

  final SharedPreferencesDataSource _sharedPreferencesRepository;

  Future<RandomImage?> call() async {
    Color? backgroundColor;

    final lastUrl = await _sharedPreferencesRepository.getLastRandomImageUrl();
    final lastColor = await _sharedPreferencesRepository.getLastBackgroundColor();

    if (lastColor != null) {
      backgroundColor = Color(lastColor);
    }
    if (lastUrl != null) {
      return RandomImage(url: lastUrl, backgroundColor: backgroundColor);
    }
    return null;
  }
}
