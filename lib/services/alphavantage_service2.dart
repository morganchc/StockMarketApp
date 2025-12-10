import 'dart:convert';
import 'package:http/http.dart' as http;
import 'environment_service.dart';
import '../data/mock_data.dart';
import '../models/currencies_data.dart';

class AlphaVantageService {
  static String get apiKey => EnvironmentService.alphaApiKey;
  static String get baseUrl => EnvironmentService.alphaBaseUrl;

  final List<Map<String, String>> currencyPairs = [
    {'from': 'EUR', 'to': 'USD'},
    {'from': 'USD', 'to': 'JPY'},
    {'from': 'USD', 'to': 'MXN'},
    {'from': 'USD', 'to': 'CAD'},
    {'from': 'USD', 'to': 'GBP'},
    {'from': 'USD', 'to': 'AUD'},
  ];

  // Fetch top currencies
  Future<List<CurrencyData>> fetchCurrencyData() async {
    // If API disabled, return mock currencies immediately
    if (!EnvironmentService.apiEnabled) {
      return MockData.currencies;
    }

    List<CurrencyData> currencies = [];

    for (var pair in currencyPairs) {
      final from = pair['from']!;
      final to = pair['to']!;
      final url = Uri.parse(
        '$baseUrl?function=FX_DAILY&from_symbol=$from&to_symbol=$to&apikey=$apiKey&outputsize=compact',
      );

      try {
        final response = await http.get(url);
        if (response.statusCode == 200) {
          final jsonData = json.decode(response.body);

          if (jsonData.containsKey('Time Series FX (Daily)')) {
            currencies.add(CurrencyData.fromTimeSeries(from, to, jsonData));
          } else if (jsonData.containsKey('Note')) {
            print('Rate limit hit: ${jsonData['Note']}');
          } else if (jsonData.containsKey('Error Message')) {
            print(
              'Invalid API call for $from/$to: ${jsonData['Error Message']}',
            );
          } else {
            print('Unexpected response for $from/$to: $jsonData');
          }
        } else {
          print('Failed to load data for $from/$to');
        }
      } catch (e) {
        print('Error fetching $from/$to: $e');
      }
    }
    return currencies;
  }
}
