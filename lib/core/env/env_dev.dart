import 'package:envied/envied.dart';

part 'env_dev.g.dart';

/// Development environment variables.
/// Generated from `.env.dev` — never commit that file to source control.
@Envied(path: '.env.dev', obfuscate: true)
abstract class EnvDev {
  @EnviedField(varName: 'BASE_URL')
  static final String baseUrl = _EnvDev.baseUrl;

  @EnviedField(varName: 'API_KEY')
  static final String apiKey = _EnvDev.apiKey;
}
