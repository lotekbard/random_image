import 'package:aurora/core/shared_preferences/cached_image_color.dart';

abstract class SharedPreferencesDataSource {
  Future<bool> setLastRandomImageUrl(String url);

  Future<String?> getLastRandomImageUrl();

  Future<bool> setLastBackgroundColor(int colorValue);

  Future<int?> getLastBackgroundColor();

  Future<bool> saveCachedImageColors(CachedImageColorList colorList);

  Future<CachedImageColorList> getCachedImageColors();

  Future<bool> setDarkMode(bool isDark);

  Future<bool?> getDarkMode();
}
