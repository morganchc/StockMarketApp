import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/stock_detail.dart';
import '../models/stock_data.dart';
import '../models/chart_data.dart';
import '../data/trending_stocks.dart';
import 'environment_service.dart';

// Service to fetch stock data from Marketstack API
class MarketstackService {
  static String get _baseUrl => EnvironmentService.baseUrl;
  static String get _apiKey => EnvironmentService.marketstackApiKey;

  // Get trending stocks data
  static Future<List<StockData>> getTrendingStocks() async {
    try {
      final symbols = TrendingStocks.symbols.take(5).join(',');
      final url = '$_baseUrl/eod/latest?access_key=$_apiKey&symbols=$symbols';

      final response = await http.get(Uri.parse(url));
      // Check if the response is successful, parse JSON data
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final stocksData = data['data'] as List;

        return stocksData.map((item) {
          final symbol = item['symbol'] ?? '';
          final name = TrendingStocks.symbolToName[symbol] ?? symbol;

          return StockData(
            symbol: symbol,
            name: name,
            close: (item['close'] ?? 0.0).toDouble(),
            change: _calculateChange(item),
            changePercent: _calculateChangePercent(item),
            date: item['date'] ?? '',
            open: (item['open'] ?? 0.0).toDouble(),
            high: (item['high'] ?? 0.0).toDouble(),
            volume: (item['volume'] ?? 0.0).toDouble(),
            low: (item['low'] ?? 0.0).toDouble(),
            previousClose: (item['close'] ?? 0.0).toDouble(),
          );
        }).toList();
      } else {
        throw Exception('Failed to load stock data: ${response.statusCode}');
      }
      // If the API call fails, catch the error and display error message & return mock data
    } catch (e) {
      print('Error fetching trending stocks: $e');
      return _getMockData();
    }
  }

  // Helper methods to calculate change and change percent
  static double _calculateChange(Map<String, dynamic> item) {
    final close = (item['close'] ?? 0.0).toDouble();
    final open = (item['open'] ?? close).toDouble();
    return close - open;
  }

  static double _calculateChangePercent(Map<String, dynamic> item) {
    final close = (item['close'] ?? 0.0).toDouble();
    final open = (item['open'] ?? close).toDouble();
    if (open == 0) return 0.0;
    return ((close - open) / open) * 100;
  }

  // Get watchlist stocks data (Shopify, Tesla, Apple, Amazon, Intel)
  static Future<List<StockData>> getWatchlistStocks() async {
    try {
      // Define watchlist symbols and their display names
      final watchlistSymbols = ['SHOP', 'TSLA', 'AAPL', 'AMZN', 'INTC'];
      final symbolToName = {
        'SHOP': 'Shopify Inc.',
        'TSLA': 'Tesla Inc.',
        'AAPL': 'Apple Inc.',
        'AMZN': 'Amazon.com Inc.',
        'INTC': 'Intel Corporation',
      };

      final symbols = watchlistSymbols.join(',');
      final url = '$_baseUrl/eod/latest?access_key=$_apiKey&symbols=$symbols';

      final response = await http.get(Uri.parse(url));

      // Check if the response is successful, parse JSON data
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final stocksData = data['data'] as List;

        return stocksData.map((item) {
          final symbol = item['symbol'] ?? '';
          final name = symbolToName[symbol] ?? symbol;

          return StockData(
            symbol: symbol,
            name: name,
            close: (item['close'] ?? 0.0).toDouble(),
            change: _calculateChange(item),
            changePercent: _calculateChangePercent(item),
            date: item['date'] ?? '',
            open: (item['open'] ?? 0.0).toDouble(),
            high: (item['high'] ?? 0.0).toDouble(),
            volume: (item['volume'] ?? 0.0).toDouble(),
            low: (item['low'] ?? 0.0).toDouble(),
            previousClose: (item['close'] ?? 0.0).toDouble(),
          );
        }).toList();
      } else {
        throw Exception(
          'Failed to load watchlist data: ${response.statusCode}',
        );
      }
      // If the API call fails, catch the error and return mock data
    } catch (e) {
      print('Error fetching watchlist stocks: $e');
      return _getMockWatchlistData();
    }
  }

  // Get holdings stocks data (Google, Meta, PayPal, IBM, SAP, Microsoft)
  static Future<List<StockData>> getHoldingsStocks() async {
    try {
      // Define holdings symbols and their display names
      final holdingsSymbols = ['GOOGL', 'META', 'PYPL', 'IBM', 'SAP', 'MSFT'];
      final symbolToName = {
        'GOOGL': 'Alphabet Inc.',
        'META': 'Meta Platforms Inc.',
        'PYPL': 'PayPal Holdings Inc.',
        'IBM': 'International Business Machines Corp.',
        'SAP': 'SAP SE',
        'MSFT': 'Microsoft Corporation',
      };

      final symbols = holdingsSymbols.join(',');
      final url = '$_baseUrl/eod/latest?access_key=$_apiKey&symbols=$symbols';

      final response = await http.get(Uri.parse(url));

      // Check if the response is successful, parse JSON data
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final stocksData = data['data'] as List;

        return stocksData.map((item) {
          final symbol = item['symbol'] ?? '';
          final name = symbolToName[symbol] ?? symbol;

          return StockData(
            symbol: symbol,
            name: name,
            close: (item['close'] ?? 0.0).toDouble(),
            change: _calculateChange(item),
            changePercent: _calculateChangePercent(item),
            date: item['date'] ?? '',
            open: (item['open'] ?? 0.0).toDouble(),
            high: (item['high'] ?? 0.0).toDouble(),
            volume: (item['volume'] ?? 0.0).toDouble(),
            low: (item['low'] ?? 0.0).toDouble(),
            previousClose: (item['close'] ?? 0.0).toDouble(),
          );
        }).toList();
      } else {
        throw Exception('Failed to load holdings data: ${response.statusCode}');
      }
      // If the API call fails, catch the error and return mock data
    } catch (e) {
      print('Error fetching holdings stocks: $e');
      return _getMockHoldingsData();
    }
  }

  // Get stock detail information
  static Future<StockDetail> getStockDetail(String symbol) async {
    try {
      final url = '$_baseUrl/tickers/$symbol?access_key=$_apiKey';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return StockDetail.fromJson(data);
      } else {
        throw Exception('Failed to load stock detail');
      }
    } catch (e) {
      print('Error fetching stock detail: $e');
      // Return MOCK DATA in case API call fails
      return _getMockStockDetail(symbol);
    }
  }

  // Get chart data for the last 7 days
  static Future<List<ChartData>> getChartData(
    String symbol, {
    int days = 10,
  }) async {
    try {
      final endDate = DateTime.now();
      final startDate = endDate.subtract(Duration(days: days));

      final dateFrom = _formatDate(startDate);
      final dateTo = _formatDate(endDate);

      final url =
          '$_baseUrl/eod?access_key=$_apiKey&symbols=$symbol&date_from=$dateFrom&date_to=$dateTo';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final chartData = data['data'] as List;

        return chartData.map((item) => ChartData.fromJson(item)).toList()
          ..sort((a, b) => a.date.compareTo(b.date)); // Sort by date
      } else {
        throw Exception('Failed to load chart data');
      }
    } catch (e) {
      print('Error fetching chart data: $e');
      // Return MOCK DATA in case API call fails
      return _getMockChartData(symbol);
    }
  }

  // Helper method to format date to YYYY-MM-DD
  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // MOCK DATA for stock info in case API call fails
  static List<StockData> _getMockData() {
    return [
      StockData(
        symbol: 'AAPL',
        name: 'Apple Inc.',
        close: 175.43,
        change: 2.15,
        changePercent: 1.24,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'MSFT',
        name: 'Microsoft Corporation',
        close: 384.52,
        change: -1.23,
        changePercent: -0.32,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'GOOGL',
        name: 'Alphabet Inc.',
        close: 142.56,
        change: 3.45,
        changePercent: 2.48,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'TSLA',
        name: 'Tesla Inc.',
        close: 238.45,
        change: -5.67,
        changePercent: -2.32,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'META',
        name: 'Meta Platforms Inc.',
        close: 353.96,
        change: 8.23,
        changePercent: 2.38,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
    ];
  }

  // MOCK DATA for stock details in case API call fails
  static StockDetail _getMockStockDetail(String symbol) {
    final mockDetails = {
      'AAPL': StockDetail(
        symbol: 'AAPL',
        name: 'Apple Inc.',
        exchange: 'NASDAQ',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.apple.com',
        description:
            'Apple Inc. designs, manufactures, and markets smartphones, personal computers, tablets, wearables, and accessories worldwide.',
        ceo: 'Tim Cook',
        sector: 'Technology',
        industry: 'Consumer Electronics',
      ),
      'MSFT': StockDetail(
        symbol: 'MSFT',
        name: 'Microsoft Corporation',
        exchange: 'NASDAQ',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.microsoft.com',
        description:
            'Microsoft Corporation develops, licenses, and supports software, services, devices, and solutions worldwide.',
        ceo: 'Satya Nadella',
        sector: 'Technology',
        industry: 'Software',
      ),
      'GOOGL': StockDetail(
        symbol: 'GOOGL',
        name: 'Alphabet Inc.',
        exchange: 'NASDAQ',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.alphabet.com',
        description:
            'Alphabet Inc. provides online advertising services in the United States, Europe, the Middle East, Africa, the Asia-Pacific, Canada, and Latin America.',
        ceo: 'Sundar Pichai',
        sector: 'Technology',
        industry: 'Internet Content & Information',
      ),
      'TSLA': StockDetail(
        symbol: 'TSLA',
        name: 'Tesla Inc.',
        exchange: 'NASDAQ',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.tesla.com',
        description:
            'Tesla, Inc. designs, develops, manufactures, leases, and sells electric vehicles, and energy generation and storage systems.',
        ceo: 'Elon Musk',
        sector: 'Consumer Cyclical',
        industry: 'Auto Manufacturers',
      ),
      'META': StockDetail(
        symbol: 'META',
        name: 'Meta Platforms Inc.',
        exchange: 'NASDAQ',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.meta.com',
        description:
            'Meta Platforms, Inc. develops products that enable people to connect and share with friends and family through mobile devices, personal computers, virtual reality headsets, and wearables.',
        ceo: 'Mark Zuckerberg',
        sector: 'Communication Services',
        industry: 'Internet Content & Information',
      ),
      'SHOP': StockDetail(
        symbol: 'SHOP',
        name: 'Shopify Inc.',
        exchange: 'NYSE',
        currency: 'USD',
        country: 'Canada',
        type: 'Common Stock',
        website: 'https://www.shopify.com',
        description:
            'Shopify Inc. provides a cloud-based, multi-channel commerce platform for small and medium-sized businesses worldwide. The company enables merchants to design, set up, and manage their stores across multiple sales channels, including web and mobile storefronts, physical retail locations, social media storefronts, and marketplaces.',
        ceo: 'Harley Finkelstein',
        sector: 'Technology',
        industry: 'Software—Application',
      ),
      'AMZN': StockDetail(
        symbol: 'AMZN',
        name: 'Amazon.com, Inc.',
        exchange: 'NASDAQ',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.amazon.com',
        description:
            'Amazon.com, Inc. engages in the retail sale of consumer products and subscriptions in North America and internationally. It operates through North America, International, and Amazon Web Services (AWS) segments.',
        ceo: 'Andy Jassy',
        sector: 'Consumer Cyclical',
        industry: 'Internet Retail',
      ),
      'INTC': StockDetail(
        symbol: 'INTC',
        name: 'Intel Corporation',
        exchange: 'NASDAQ',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.intel.com',
        description:
            'Intel Corporation designs, manufactures, and sells essential technologies for the cloud, smart devices, and data centers. It is one of the world’s largest semiconductor chip manufacturers.',
        ceo: 'Pat Gelsinger',
        sector: 'Technology',
        industry: 'Semiconductors',
      ),
      'PYPL': StockDetail(
        symbol: 'PYPL',
        name: 'PayPal Holdings, Inc.',
        exchange: 'NASDAQ',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.paypal.com',
        description:
            'PayPal Holdings, Inc. operates a technology platform that enables digital and mobile payments on behalf of consumers and merchants worldwide.',
        ceo: 'Alex Chriss',
        sector: 'Financial Services',
        industry: 'Credit Services',
      ),
      'IBM': StockDetail(
        symbol: 'IBM',
        name: 'International Business Machines Corporation',
        exchange: 'NYSE',
        currency: 'USD',
        country: 'United States',
        type: 'Common Stock',
        website: 'https://www.ibm.com',
        description:
            'IBM provides integrated solutions and services worldwide, including hybrid cloud and artificial intelligence (AI) products for business operations and digital transformation.',
        ceo: 'Arvind Krishna',
        sector: 'Technology',
        industry: 'Information Technology Services',
      ),
      'SAP': StockDetail(
        symbol: 'SAP',
        name: 'SAP SE',
        exchange: 'FWB',
        currency: 'EUR',
        country: 'Germany',
        type: 'Common Stock',
        website: 'https://www.sap.com',
        description:
            'SAP SE is a global provider of business software and services, offering solutions for finance, supply chain, and customer experience.',
        ceo: 'Bill McDermott',
        sector: 'Technology',
        industry: 'Software—Infrastructure',
      ),
    };

    return mockDetails[symbol] ?? StockDetail(symbol: symbol, name: symbol);
  }

  // MOCK DATA for chart details in case API call fails
  static List<ChartData> _getMockChartData(String symbol) {
    final basePrice =
        symbol == 'AAPL'
            ? 175.0
            : symbol == 'MSFT'
            ? 380.0
            : symbol == 'GOOGL'
            ? 140.0
            : symbol == 'TSLA'
            ? 240.0
            : symbol == 'META'
            ? 350.0
            : 100.0;
    final now = DateTime.now();
    // Generate mock chart data for the last 7 days with a slight upward trend
    return List.generate(7, (index) {
      final date = now.subtract(Duration(days: 6 - index));
      final randomFactor = 0.95 + (index * 0.02); // Slight upward trend
      final price = basePrice * randomFactor;

      return ChartData(
        date: date,
        open: price - 1.0,
        high: price + 2.0,
        low: price - 2.0,
        close: price,
        volume: 50000000 + (index * 1000000),
      );
    });
  }

  // MOCK DATA for watchlist stocks in case API call fails
  static List<StockData> _getMockWatchlistData() {
    return [
      StockData(
        symbol: 'SHOP',
        name: 'Shopify Inc.',
        close: 63.47,
        change: 1.23,
        changePercent: 1.98,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'TSLA',
        name: 'Tesla Inc.',
        close: 238.45,
        change: -5.67,
        changePercent: -2.32,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'AAPL',
        name: 'Apple Inc.',
        close: 175.43,
        change: 2.15,
        changePercent: 1.24,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'AMZN',
        name: 'Amazon.com Inc.',
        close: 153.32,
        change: 0.87,
        changePercent: 0.57,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'INTC',
        name: 'Intel Corporation',
        close: 43.21,
        change: -0.34,
        changePercent: -0.78,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
    ];
  }

  // MOCK DATA for holdings stocks in case API call fails
  static List<StockData> _getMockHoldingsData() {
    return [
      StockData(
        symbol: 'GOOGL',
        name: 'Alphabet Inc.',
        close: 142.65,
        change: 2.34,
        changePercent: 1.67,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'META',
        name: 'Meta Platforms Inc.',
        close: 507.32,
        change: -8.45,
        changePercent: -1.64,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'PYPL',
        name: 'PayPal Holdings Inc.',
        close: 58.74,
        change: 1.23,
        changePercent: 2.14,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'IBM',
        name: 'International Business Machines Corp.',
        close: 195.43,
        change: -0.87,
        changePercent: -0.44,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'SAP',
        name: 'SAP SE',
        close: 65.82,
        change: 3.15,
        changePercent: 5.02,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
      StockData(
        symbol: 'MSFT',
        name: 'Microsoft Corporation',
        close: 420.17,
        change: 5.67,
        changePercent: 1.37,
        date: '2024-01-15',
        open: 0,
        high: 0,
        volume: 0,
        low: 0,
        previousClose: 0,
      ),
    ];
  }
}
