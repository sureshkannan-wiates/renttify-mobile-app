import 'package:envied/envied.dart';

part 'env_staging.g.dart';

/// Staging environment variables.
/// Generated from `.env.staging` — never commit that file to source control.
@Envied(path: '.env.staging', obfuscate: true)
abstract class EnvStaging {
  @EnviedField(varName: 'BASE_URL')
  static final String baseUrl = _EnvStaging.baseUrl;

  @EnviedField(varName: 'API_KEY')
  static final String apiKey = _EnvStaging.apiKey;
}
