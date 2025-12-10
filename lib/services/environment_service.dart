import 'package:flutter_dotenv/flutter_dotenv.dart';

// Sets the api key and url for APIs using values from your .env file (to secure API key)
class EnvironmentService {
  static String get marketstackApiKey => dotenv.env['API_KEY'] ?? '';
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'http://api.marketstack.com/v1';

  static String get alphaApiKey => dotenv.env['ALPHA_API_KEY'] ?? '';
  static String get alphaBaseUrl =>
      dotenv.env['ALPHA_BASE_URL'] ?? 'https://www.alphavantage.co/query';

  // Flag to check whether real API calls are enabled
  static bool get apiEnabled =>
      (dotenv.env['API_ENABLED'] ?? 'true').toLowerCase() == 'false';
}
