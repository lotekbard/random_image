import 'package:aurora/core/shared_preferences/cached_image_color.dart';
import 'package:aurora/core/shared_preferences/shared_preferences_data_source.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@LazySingleton(as: SharedPreferencesDataSource)
class SharedPreferencesRepository implements SharedPreferencesDataSource {
  static const _darkModeKey = 'darkModeKey';
  static const _lastRandomImageUrlKey = 'lastRandomImageUrlKey';
  static const _lastBackgroundColorKey = 'lastBackgroundColorKey';
  static const _cachedImageColorsKey = 'cachedImageColorsKey';

  SharedPreferences? _sharedPreferences;

  Future<SharedPreferences> _getSharedPreferences() async {
    _sharedPreferences ??= await SharedPreferences.getInstance();
    return _sharedPreferences!;
  }

  @override
  Future<bool> setLastRandomImageUrl(String token) async =>
      _setString(_lastRandomImageUrlKey, token);

  @override
  Future<String?> getLastRandomImageUrl() async =>
      _getString(_lastRandomImageUrlKey);

  @override
  Future<bool> setLastBackgroundColor(int colorValue) async =>
      _setInt(_lastBackgroundColorKey, colorValue);

  @override
  Future<int?> getLastBackgroundColor() async =>
      _getInt(_lastBackgroundColorKey);

  @override
  Future<bool> saveCachedImageColors(CachedImageColorList colorList) async =>
      _setString(_cachedImageColorsKey, colorList.toJsonString());

  @override
  Future<CachedImageColorList> getCachedImageColors() async {
    final jsonString = await _getString(_cachedImageColorsKey);
    return CachedImageColorList.fromJsonString(jsonString);
  }

  @override
  Future<bool> setDarkMode(bool isDark) async => _setBool(_darkModeKey, isDark);

  @override
  Future<bool?> getDarkMode() async => _getBool(_darkModeKey);

  Future<bool> _setBool(String key, bool value) async =>
      (await _getSharedPreferences()).setBool(key, value);

  Future<bool?> _getBool(String key) async =>
      (await _getSharedPreferences()).getBool(key);

  Future<bool> _setString(String key, String value) async =>
      (await _getSharedPreferences()).setString(key, value);

  Future<String?> _getString(String key) async =>
      (await _getSharedPreferences()).getString(key);

  Future<bool> _setInt(String key, int value) async =>
      (await _getSharedPreferences()).setInt(key, value);

  Future<int?> _getInt(String key) async =>
      (await _getSharedPreferences()).getInt(key);
}
