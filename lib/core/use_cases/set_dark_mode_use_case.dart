import 'package:aurora/core/shared_preferences/shared_preferences_data_source.dart';
import 'package:injectable/injectable.dart';

@injectable
class SetDarkModeUseCase {
  const SetDarkModeUseCase(this._sharedPreferencesRepository);

  final SharedPreferencesDataSource _sharedPreferencesRepository;

  Future<bool> call(bool isDark) async =>
      _sharedPreferencesRepository.setDarkMode(isDark);
}
