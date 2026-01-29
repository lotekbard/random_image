import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: 'lib/core/environment/.env', obfuscate: true)
abstract class Env {
  @EnviedField(varName: 'API_URL')
  static final String apiUrl = _Env.apiUrl;

  @EnviedField(varName: 'POSTHOG_API_KEY')
  static String posthogApiKey = _Env.posthogApiKey;

  @EnviedField(varName: 'SENTRY_DSN')
  static String sentryDsn = _Env.sentryDsn;
}
