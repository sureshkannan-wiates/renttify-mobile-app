import 'package:envied/envied.dart';

part 'env_prod.g.dart';

/// Production environment variables.
/// Generated from `.env.prod` — never commit that file to source control.
@Envied(path: '.env.prod', obfuscate: true)
abstract class EnvProd {
  @EnviedField(varName: 'BASE_URL')
  static final String baseUrl = _EnvProd.baseUrl;

  @EnviedField(varName: 'API_KEY')
  static final String apiKey = _EnvProd.apiKey;
}
