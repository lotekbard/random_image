import 'package:aurora/core/shared_preferences/shared_preferences_data_source.dart';
import 'package:injectable/injectable.dart';

@injectable
class SetLastRandomImageUseCase {
  const SetLastRandomImageUseCase(this._sharedPreferencesRepository);

  final SharedPreferencesDataSource _sharedPreferencesRepository;

  Future<void> call({required String url, int? colorValue}) async {
    await _sharedPreferencesRepository.setLastRandomImageUrl(url);
    if (colorValue != null) {
      await _sharedPreferencesRepository.setLastBackgroundColor(colorValue);
    }
  }
}
