import 'dart:async';

import 'package:aurora/core/shared_preferences/cached_image_color.dart';
import 'package:aurora/core/shared_preferences/shared_preferences_data_source.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:image/image.dart' as img;
import 'package:injectable/injectable.dart';

@lazySingleton
class ImageColorService {
  const ImageColorService(this._sharedPreferencesDataSource);

  final SharedPreferencesDataSource _sharedPreferencesDataSource;

  static const int _targetSize = 64;

  static const Duration _cacheMaxAge = Duration(hours: 6);

  static const Duration _downloadTimeout = Duration(seconds: 10);

  Future<Color?> getDominantColor(String imageUrl) async {
    try {
      final cachedColors = await _sharedPreferencesDataSource
          .getCachedImageColors();
      final cachedEntry = cachedColors.findByUrl(imageUrl);

      if (cachedEntry != null && !cachedEntry.isExpired(_cacheMaxAge)) {
        return Color(cachedEntry.colorValue);
      }

      final color = await _computeDominantColor(imageUrl);
      if (color != null) {
        await _saveToCacheColors(imageUrl, color, cachedColors);
      }
      return color;
    } catch (e) {
      debugPrint('Error getting dominant color: $e');
      return null;
    }
  }

  Future<Color?> _computeDominantColor(String imageUrl) async {
    try {
      final file = await DefaultCacheManager()
          .getSingleFile(imageUrl)
          .timeout(_downloadTimeout);

      final Uint8List imageBytes = await file.readAsBytes();
      final colorValue = await compute(_extractDominantColor, imageBytes);
      return colorValue != null ? Color(colorValue) : null;
    } on TimeoutException {
      debugPrint('Timeout downloading image: $imageUrl');
      return null;
    } catch (e) {
      debugPrint('Error computing dominant color: $e');
      return null;
    }
  }

  static int? _extractDominantColor(Uint8List imageBytes) {
    try {
      final decodedImage = img.decodeImage(imageBytes);
      if (decodedImage == null) {
        return null;
      }

      final resized = img.copyResize(
        decodedImage,
        width: _targetSize,
        height: _targetSize,
        interpolation: img.Interpolation.average,
      );

      final colorCounts = <int, int>{};
      for (int y = 0; y < resized.height; y++) {
        for (int x = 0; x < resized.width; x++) {
          final pixel = resized.getPixel(x, y);
          final r = pixel.r.toInt();
          final g = pixel.g.toInt();
          final b = pixel.b.toInt();
          final a = pixel.a.toInt();

          if (a < 128) {
            continue;
          }

          final quantizedR = (r ~/ 16) * 16;
          final quantizedG = (g ~/ 16) * 16;
          final quantizedB = (b ~/ 16) * 16;

          final colorKey =
              (255 << 24) | (quantizedR << 16) | (quantizedG << 8) | quantizedB;
          colorCounts[colorKey] = (colorCounts[colorKey] ?? 0) + 1;
        }
      }

      if (colorCounts.isEmpty) {
        return null;
      }

      int dominantColor = 0;
      int maxCount = 0;

      for (final entry in colorCounts.entries) {
        if (entry.value > maxCount) {
          maxCount = entry.value;
          dominantColor = entry.key;
        }
      }

      return dominantColor;
    } catch (e) {
      debugPrint('Error extracting dominant color: $e');
      return null;
    }
  }

  Future<void> _saveToCacheColors(
    String imageUrl,
    Color color,
    CachedImageColorList currentCache,
  ) async {
    final newEntry = CachedImageColor(
      imageUrl: imageUrl,
      colorValue: color.toARGB32(),
      cachedAt: DateTime.now(),
    );

    final updatedCache = currentCache
        .removeExpired(_cacheMaxAge)
        .addOrUpdate(newEntry);

    await _sharedPreferencesDataSource.saveCachedImageColors(updatedCache);
  }
}
