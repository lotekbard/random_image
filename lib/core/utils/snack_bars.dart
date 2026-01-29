import 'package:aurora/core/l10n/locale_keys.g.dart';
import 'package:aurora/core/styling/app_colors.dart';
import 'package:aurora/core/styling/app_text_styles.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

void showError(BuildContext context, String? text) {
  debugPrint(text);

  final colors = AppColors.ofNoListen(context);

  BotToast.showNotification(
    title: (_) => Semantics(
      label: LocaleKeys.semantics_errorSnackBarLabel.tr(),
      child: Text(
        LocaleKeys.error.tr(),
        style: AppTextStyles.interfaceLHeavy.copyWith(
          color: colors.destructiveForeground,
        ),
      ),
    ),
    subtitle: (_) => Semantics(
      label: text ?? LocaleKeys.unexpectedError.tr(),
      child: Text(
        // mlot: error message depending on what we want to show and how backend handles errors
        text ?? LocaleKeys.unexpectedError.tr(),
        style: AppTextStyles.interfaceS.copyWith(
          color: colors.destructiveForeground,
        ),
      ),
    ),
    leading: (_) =>
        Icon(Icons.error_outline, color: colors.destructiveForeground),
    trailing: (cancel) => Semantics(
      label: LocaleKeys.semantics_closeButtonLabel.tr(),
      hint: LocaleKeys.semantics_closeButtonHint.tr(),
      button: true,
      child: GestureDetector(
        onTap: cancel,
        child: Icon(Icons.close, color: colors.destructiveForeground),
      ),
    ),
    duration: const Duration(seconds: 5),
    align: Alignment.topCenter,
    margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
    backButtonBehavior: BackButtonBehavior.close,
    backgroundColor: colors.destructive,
    crossPage: false,
  );
}

void showWarning(BuildContext context, String text) {
  debugPrint(text);

  final colors = AppColors.ofNoListen(context);

  BotToast.showNotification(
    title: (_) => Semantics(
      label: LocaleKeys.semantics_warningSnackBarLabel.tr(),
      child: Text(
        LocaleKeys.warning.tr(),
        style: AppTextStyles.interfaceLHeavy.copyWith(
          color: colors.warningForeground,
        ),
      ),
    ),
    subtitle: (_) => Semantics(
      label: text,
      child: Text(
        text,
        style: AppTextStyles.interfaceS.copyWith(
          color: colors.warningForeground,
        ),
      ),
    ),
    leading: (_) =>
        Icon(Icons.warning_amber_outlined, color: colors.warningForeground),
    trailing: (cancel) => Semantics(
      label: LocaleKeys.semantics_closeButtonLabel.tr(),
      hint: LocaleKeys.semantics_closeButtonHint.tr(),
      button: true,
      child: GestureDetector(
        onTap: cancel,
        child: Icon(Icons.close, color: colors.warningForeground),
      ),
    ),
    duration: const Duration(seconds: 10),
    align: Alignment.topCenter,
    margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
    backButtonBehavior: BackButtonBehavior.close,
    backgroundColor: colors.warning,
    crossPage: false,
  );
}

