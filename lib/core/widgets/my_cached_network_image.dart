import 'package:aurora/core/l10n/locale_keys.g.dart';
import 'package:aurora/core/styling/app_colors.dart';
import 'package:aurora/core/styling/app_text_styles.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class MyCachedNetworkImage extends StatelessWidget {
  const MyCachedNetworkImage({
    super.key,
    required String url,
    required double size,
    double? borderRadius,
    double? width,
    double? height,
    Color? placeholderColor,
    BoxFit fit = BoxFit.cover,
  }) : _placeholderColor = placeholderColor,
       _height = height,
       _width = width,
       _borderRadius = borderRadius,
       _size = size,
       _url = url,
       _fit = fit;

  final String _url;
  final double _size;
  final double? _borderRadius;
  final double? _width;
  final double? _height;
  final Color? _placeholderColor;
  final BoxFit _fit;

  @override
  Widget build(BuildContext context) {
    final loadingPlaceholder = Semantics(
      label: LocaleKeys.semantics_imageLoadingPlaceholderLabel.tr(),
      child: _getPlaceholder(
        context,
        Text(LocaleKeys.loading.tr(), style: AppTextStyles.interfaceM),
      ),
    );
    final errorPlaceholder = Semantics(
      label: LocaleKeys.semantics_imageErrorPlaceholderLabel.tr(),
      child: _getPlaceholder(
        context,
        Icon(
          Icons.broken_image,
          color: AppColors.of(context).primary,
          size: 24,
        ),
      ),
    );

    final width = _width ?? _size;
    final height = _height ?? _size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(_borderRadius ?? 0),
      child: Semantics(
        label: LocaleKeys.semantics_imageLabel.tr(),
        image: true,
        child: CachedNetworkImage(
          cacheManager: CustomCacheManager.instance,
          width: width,
          height: height,
          imageUrl: _url,
          fit: _fit,
          placeholder: (_, _) => loadingPlaceholder,
          errorWidget: (_, url, error) {
            debugPrint('Failed to load image from $url:');
            debugPrint(error.toString());
            return errorPlaceholder;
          },
        ),
      ),
    );
  }

  Widget _getPlaceholder(BuildContext context, Widget? child) {
    final placeholderColor =
        _placeholderColor ?? AppColors.of(context).background;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      builder: (context, opacity, _) => Container(
        width: _width ?? _size,
        height: _height ?? _size,
        decoration: BoxDecoration(
          color: placeholderColor,
          border: Border.all(color: AppColors.of(context).primary),
        ),
        child: Center(
          child: Opacity(opacity: opacity, child: child),
        ),
      ),
    );
  }
}

class CustomCacheManager {
  static CacheManager instance = CacheManager(
    Config(
      _key,
      stalePeriod: const Duration(hours: 6),
      maxNrOfCacheObjects: 1000,
      repo: JsonCacheInfoRepository(databaseName: _key),
      fileSystem: IOFileSystem(_key),
      fileService: HttpFileService(),
    ),
  );

  static const _key = 'customCacheKey';
}
