import 'dart:async';

import 'package:aurora/core/l10n/locale_keys.g.dart';
import 'package:aurora/core/styling/app_colors.dart';
import 'package:aurora/core/styling/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AnotherButton extends StatefulWidget {
  const AnotherButton({
    super.key,
    required this.width,
    required this.isLoading,
    required this.onPressed,
  });

  final double width;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  State<AnotherButton> createState() => _AnotherButtonState();
}

class _AnotherButtonState extends State<AnotherButton> {
  bool _showLoader = false;
  Timer? _loaderTimer;

  static const _loaderDelay = Duration(milliseconds: 300);
  static const _loaderFadeDuration = Duration(milliseconds: 500);

  @override
  Widget build(BuildContext context) {
    final appColors = AppColors.of(context);
    return Semantics(
      label: LocaleKeys.semantics_anotherButtonLabel.tr(),
      hint: _showLoader
          ? LocaleKeys.semantics_anotherButtonLoadingLabel.tr()
          : LocaleKeys.semantics_anotherButtonHint.tr(),
      button: true,
      child: SizedBox(
        width: widget.width,
        child: ElevatedButton(
          onPressed: widget.isLoading ? null : widget.onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: appColors.primary.withValues(alpha: 0.9),
            foregroundColor: appColors.primaryInverted,
            disabledBackgroundColor: appColors.primary.withValues(alpha: 0.5),
            disabledForegroundColor: appColors.primaryInverted.withValues(
              alpha: 0.7,
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedOpacity(
                opacity: _showLoader ? 0.0 : 1.0,
                duration: _loaderFadeDuration,
                child: Text(
                  LocaleKeys.another.tr(),
                  style: AppTextStyles.interfaceM,
                ),
              ),
              AnimatedOpacity(
                opacity: _showLoader ? 1.0 : 0.0,
                duration: _loaderFadeDuration,
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 1.5,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      appColors.primaryInverted,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(AnotherButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isLoading && !oldWidget.isLoading) {
      _loaderTimer = Timer(_loaderDelay, () {
        if (mounted && widget.isLoading) {
          setState(() => _showLoader = true);
        }
      });
    } else if (!widget.isLoading && oldWidget.isLoading) {
      _loaderTimer?.cancel();
      if (mounted) {
        setState(() => _showLoader = false);
      }
    }
  }

  @override
  void dispose() {
    _loaderTimer?.cancel();
    super.dispose();
  }
}
