import 'package:aurora/core/di/injectable_config.dart';
import 'package:aurora/core/l10n/locale_keys.g.dart';
import 'package:aurora/core/services/connectivity_service.dart';
import 'package:aurora/core/utils/snack_bars.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ConnectivityListener extends StatefulWidget {
  const ConnectivityListener({super.key});

  @override
  State<ConnectivityListener> createState() => _ConnectivityListenerState();
}

class _ConnectivityListenerState extends State<ConnectivityListener> {
  final ConnectivityService _connectivityService = getIt<ConnectivityService>();
  bool _hasShownWarning = false;
  bool _previousConnectionState = true;

  @override
  void initState() {
    super.initState();
    _listenToConnectivity();
  }

  void _listenToConnectivity() {
    _connectivityService.onConnectivityChanged.listen((hasInternet) {
      if (!hasInternet && !_hasShownWarning && _previousConnectionState) {
        _hasShownWarning = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            showWarning(context, LocaleKeys.noInternetDetected.tr());
          }
        });
      } else if (hasInternet) {
        _hasShownWarning = false;
      }
      _previousConnectionState = hasInternet;
    });
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
