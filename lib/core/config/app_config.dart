/// Configuration globale — valeurs fournies par le chargé de connexion.
class AppConfig {
  AppConfig._();

  static const String appName = 'Somba Lelo';

  /// URL de base de la nouvelle API (dart-define ou défaut local).
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:3000/api/v1',
  );

  /// `true` = données fictives ; `false` = appels HTTP réels.
  static const bool useMockRepositories = bool.fromEnvironment(
    'USE_MOCK_API',
    defaultValue: true,
  );

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  /// Frais de livraison par défaut (aligné sur Checkout.js React).
  static const int defaultDeliveryFeeCdf = 13000;
}
