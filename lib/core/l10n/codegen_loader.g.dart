// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader{
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String,dynamic> _pl = {
  "appName": "Mobile Engineer Assignment",
  "another": "Inny",
  "loading": "Ładowanie...",
  "noInternet": "Brak połączenia z Internetem",
  "error": "Error",
  "warning": "Ostrzeżenie",
  "unexpectedError": "Wystąpił nieoczekiwany błąd.",
  "noImage": "Brak obrazu",
  "noInternetDetected": "Wykryto brak połączenia z Internetem...",
  "semantics": {
    "anotherButtonHint": "Stuknij, aby załadować inne zdjęcie",
    "anotherButtonLabel": "Przycisk Inne Zdjęcie",
    "anotherButtonLoadingLabel": "Przycisk Inne Zdjęcie w stanie ładowania",
    "imageLabel": "Losowe zdjęcie z Internetu",
    "imagePlaceholderLabel": "Zastępcze miejsce dla losowego obrazu",
    "imageLoadingPlaceholderLabel": "Zastępcze miejsce ładowania dla losowego obrazu pokazujące wskaźnik ładowania",
    "imageErrorPlaceholderLabel": "Zastępcze miejsce błędu dla losowego obrazu pokazujące ikonę obrazu błędu",
    "noInternetLabel": "Wskaźnik braku połączenia z Internetem",
    "errorSnackBarLabel": "Error SnackBar",
    "warningSnackBarLabel": "Pasek ostrzeżeń",
    "closeButtonLabel": "Przycisk Zamknij",
    "closeButtonHint": "Stuknij, aby zamknąć snackbar"
  }
};
static const Map<String,dynamic> _en = {
  "appName": "Mobile Engineer Assignment",
  "another": "Another",
  "loading": "Loading...",
  "noInternet": "No Internet Connection",
  "retrying": "Retrying...",
  "error": "Error",
  "warning": "Warning",
  "unexpectedError": "An unexpected error occurred.",
  "noImage": "No image",
  "noInternetDetected": "No internet connection detected...",
  "semantics": {
    "anotherButtonHint": "Tap to load another image",
    "anotherButtonLabel": "Another Image Button",
    "anotherButtonLoadingLabel": "Another Image Button in loading state",
    "imageLabel": "Random Image from the Internet",
    "imagePlaceholderLabel": "Placeholder for Random Image",
    "imageLoadingPlaceholderLabel": "Loading Placeholder for Random Image showing loading spinner",
    "imageErrorPlaceholderLabel": "Error Placeholder for Random Image showing error image icon",
    "noInternetLabel": "No Internet Connection Indicator",
    "errorSnackBarLabel": "Error Snackbar",
    "warningSnackBarLabel": "Warning Snackbar",
    "closeButtonLabel": "Close Button",
    "closeButtonHint": "Tap to close the snackbar"
  }
};
static const Map<String, Map<String,dynamic>> mapLocales = {"pl": _pl, "en": _en};
}
