import 'package:aurora/core/widgets/my_cached_network_image.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AnimatedImage extends StatefulWidget {
  const AnimatedImage({
    super.key,
    required this.currentUrl,
    required this.previousUrl,
    required this.size,
    required this.duration,
  });

  final String currentUrl;
  final String? previousUrl;
  final double size;
  final Duration duration;

  @override
  State<AnimatedImage> createState() => _AnimatedImageState();
}

class _AnimatedImageState extends State<AnimatedImage> {
  String? _readyUrl;
  String? _previousReadyUrl;
  bool _isPreloading = false;

  @override
  void initState() {
    super.initState();
    _precacheImage(widget.currentUrl);
  }

  @override
  void didUpdateWidget(AnimatedImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentUrl != widget.currentUrl) {
      _precacheImage(widget.currentUrl);
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayUrl = _readyUrl ?? widget.currentUrl;
    final displayPreviousUrl = _previousReadyUrl ?? widget.previousUrl;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (displayPreviousUrl != null && displayPreviousUrl.isNotEmpty)
            MyCachedNetworkImage(
              url: displayPreviousUrl,
              size: widget.size,
              fit: BoxFit.cover,
            ),
          AnimatedSwitcher(
            duration: widget.duration,
            switchInCurve: Curves.easeIn,
            switchOutCurve: Curves.easeOut,
            child: MyCachedNetworkImage(
              key: ValueKey(displayUrl),
              url: displayUrl,
              size: widget.size,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _precacheImage(String url) async {
    if (_isPreloading) {
      return;
    }
    _isPreloading = true;

    try {
      final cacheManager = CustomCacheManager.instance;
      await cacheManager.getSingleFile(url);

      if (mounted) {
        await precacheImage(
          CachedNetworkImageProvider(url, cacheManager: cacheManager),
          context,
        );
      }

      if (mounted) {
        setState(() {
          _previousReadyUrl = _readyUrl;
          _readyUrl = url;
        });
      }
    } catch (e) {
      debugPrint('Failed to precache image: $e');
      if (mounted) {
        setState(() {
          _previousReadyUrl = _readyUrl;
          _readyUrl = url;
        });
      }
    } finally {
      _isPreloading = false;
    }
  }
}
