import 'dart:convert';
import 'package:http/http.dart' as http;
import 'environment_service.dart';
import '../data/mock_data.dart';

class AlphaVantageService {
  static String get apiKey => EnvironmentService.alphaApiKey;
  static String get baseUrl => EnvironmentService.alphaBaseUrl;

  // Fetch top gainers, losers, and most active stocks
  Future<Map<String, dynamic>> fetchTopStocks() async {
    // If API disabled, return mock data
    if (!EnvironmentService.apiEnabled) {
      return MockData.topStocks;
    }

    final url = '$baseUrl?function=TOP_GAINERS_LOSERS&apikey=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception(
          'Failed to load top stocks data: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching top stocks data: $e');
    }
  }
}
