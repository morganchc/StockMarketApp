import '../models/currencies_data.dart';

class MockData {
  // Sample data for top stocks response
  static const Map<String, dynamic> topStocks = {
    'top_gainers': [
      {'ticker': 'AAPL', 'price': '195.12', 'change_percent': '2.3'},
      {'ticker': 'TSLA', 'price': '245.50', 'change_percent': '1.8'},
    ],
    'top_losers': [
      {'ticker': 'NFLX', 'price': '420.30', 'change_percent': '-2.1'},
      {'ticker': 'ZM', 'price': '72.40', 'change_percent': '-1.5'},
    ],
    'most_active': [
      {'ticker': 'AMZN', 'price': '123.50', 'change_percent': '0.9'},
      {'ticker': 'MSFT', 'price': '340.10', 'change_percent': '0.4'},
    ],
  };

  // Sample currency data
  static final List<CurrencyData> currencies = [
    CurrencyData(symbol: 'EUR/USD', price: 1.10, changePercent: 0.45),
    CurrencyData(symbol: 'USD/JPY', price: 160.30, changePercent: -0.25),
    CurrencyData(symbol: 'USD/MXN', price: 18.25, changePercent: 0.10),
    CurrencyData(symbol: 'USD/CAD', price: 1.35, changePercent: -0.05),
    CurrencyData(symbol: 'USD/GBP', price: 0.78, changePercent: 0.30),
  ];
}
