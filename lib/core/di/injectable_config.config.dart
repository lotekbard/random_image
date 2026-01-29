// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/random_image/presentation/bloc/random_image_bloc.dart'
    as _i790;
import '../../features/splash/presentation/bloc/splash_bloc.dart' as _i442;
import '../data/remote/api_config.dart' as _i241;
import '../data/remote/random_image/repository/remote_random_image_data_source.dart'
    as _i231;
import '../data/remote/random_image/repository/remote_random_image_repository.dart'
    as _i428;
import '../services/connectivity_service.dart' as _i47;
import '../services/image_color_service.dart' as _i252;
import '../shared_preferences/shared_preferences_data_source.dart' as _i295;
import '../shared_preferences/shared_preferences_repository.dart' as _i599;
import '../theme/theme_service.dart' as _i499;
import '../use_cases/get_dark_mode_use_case.dart' as _i965;
import '../use_cases/get_last_random_image_use_case.dart' as _i565;
import '../use_cases/request_random_image_use_case.dart' as _i459;
import '../use_cases/set_dark_mode_use_case.dart' as _i517;
import '../use_cases/set_last_random_image_use_case.dart' as _i229;
import 'external_packages_module.dart' as _i799;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final externalPackagesModule = _$ExternalPackagesModule();
    gh.lazySingleton<_i895.Connectivity>(
      () => externalPackagesModule.connectivity,
    );
    gh.lazySingleton<_i241.ApiConfig>(() => _i241.ApiConfig());
    gh.lazySingleton<_i295.SharedPreferencesDataSource>(
      () => _i599.SharedPreferencesRepository(),
    );
    gh.lazySingleton<_i231.RemoteRandomImageDataSource>(
      () => _i428.RemoteRandomImageRepository(gh<_i241.ApiConfig>()),
    );
    gh.lazySingleton<_i47.ConnectivityService>(
      () => _i47.ConnectivityService(gh<_i895.Connectivity>()),
    );
    gh.factory<_i229.SetLastRandomImageUseCase>(
      () => _i229.SetLastRandomImageUseCase(
        gh<_i295.SharedPreferencesDataSource>(),
      ),
    );
    gh.factory<_i965.GetDarkModeUseCase>(
      () => _i965.GetDarkModeUseCase(gh<_i295.SharedPreferencesDataSource>()),
    );
    gh.factory<_i517.SetDarkModeUseCase>(
      () => _i517.SetDarkModeUseCase(gh<_i295.SharedPreferencesDataSource>()),
    );
    gh.factory<_i565.GetLastRandomImageUseCase>(
      () => _i565.GetLastRandomImageUseCase(
        gh<_i295.SharedPreferencesDataSource>(),
      ),
    );
    gh.lazySingleton<_i252.ImageColorService>(
      () => _i252.ImageColorService(gh<_i295.SharedPreferencesDataSource>()),
    );
    gh.lazySingleton<_i499.ThemeService>(
      () => _i499.ThemeService(
        gh<_i965.GetDarkModeUseCase>(),
        gh<_i517.SetDarkModeUseCase>(),
      ),
    );
    gh.factory<_i459.RequestRandomImageUseCase>(
      () => _i459.RequestRandomImageUseCase(
        gh<_i231.RemoteRandomImageDataSource>(),
      ),
    );
    gh.lazySingleton<_i790.RandomImageBloc>(
      () => _i790.RandomImageBloc(
        gh<_i459.RequestRandomImageUseCase>(),
        gh<_i229.SetLastRandomImageUseCase>(),
        gh<_i252.ImageColorService>(),
      ),
    );
    gh.factory<_i442.SplashBloc>(
      () => _i442.SplashBloc(
        gh<_i459.RequestRandomImageUseCase>(),
        gh<_i565.GetLastRandomImageUseCase>(),
        gh<_i229.SetLastRandomImageUseCase>(),
        gh<_i252.ImageColorService>(),
        gh<_i47.ConnectivityService>(),
      ),
    );
    return this;
  }
}

class _$ExternalPackagesModule extends _i799.ExternalPackagesModule {}
