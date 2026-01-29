import 'package:flutter/foundation.dart';

abstract class Analytics {
  static bool get isEnabled => !kDebugMode;

  static const _anotherPressed = 'AnotherPressed';

  static void anotherPressed() {
    if (!isEnabled) {
      return;
    }
    _log(eventName: _anotherPressed);
  }

  static void _log({
    required String eventName,
    // Map<String, String> properties = const {},
  }) {
    // Posthog().capture(eventName: eventName, properties: properties);
  }
}
