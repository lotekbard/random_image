import 'package:aurora/core/shared_preferences/shared_preferences_data_source.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetDarkModeUseCase {
  const GetDarkModeUseCase(this._sharedPreferencesRepository);

  final SharedPreferencesDataSource _sharedPreferencesRepository;

  Future<bool?> call() async => _sharedPreferencesRepository.getDarkMode();
}
