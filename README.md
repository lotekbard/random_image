## Getting Started

Tiny mobile app that fetches a random image

## Commands to run after cloning the repo

flutter pub get;
dart run build_runner build --delete-conflicting-outputs;
dart run easy_localization:generate -S assets/translations -O lib/core/l10n -f keys -o locale_keys.g.dart;dart run easy_localization:generate -S assets/translations -O lib/core/l10n;

## What else could be done:
* app icon for both dark/light mode
* accessibility
  * high contrast mode for WCAG
  * buttons to increase/decrease font size
* depending on the needs - Drift DB instead of the Shared Preferences for caching
* posthog/sentry configuration
* tests - unit/widget/integration

## Videos of app's usage
* 1: https://www.loom.com/share/0019acd36d934faeae6b3a6d1d268ded
* 2: https://www.loom.com/share/5d66602d988444d6bca98fee825678d9