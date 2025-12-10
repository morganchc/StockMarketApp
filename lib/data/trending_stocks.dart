// Trending stocks data we want
class TrendingStocks {
  static const List<Map<String, String>> trendingList = [
    {'symbol': 'AAPL', 'name': 'Apple Inc.'},
    {'symbol': 'MSFT', 'name': 'Microsoft Corporation'},
    {'symbol': 'GOOGL', 'name': 'Alphabet Inc.'},
    {'symbol': 'AMZN', 'name': 'Amazon.com Inc.'},
    {'symbol': 'TSLA', 'name': 'Tesla Inc.'},
    {'symbol': 'META', 'name': 'Meta Platforms Inc.'},
    {'symbol': 'NVDA', 'name': 'NVIDIA Corporation'},
    {'symbol': 'NFLX', 'name': 'Netflix Inc.'},
  ];
  // Listing all trending stocks to be shown by getting their symbols and names to make API requests easier to get the data
  static List<String> get symbols =>
      trendingList.map((e) => e['symbol']!).toList();
  // Mapping the symbols to their names to make API requests easier to get the data
  static Map<String, String> get symbolToName => Map.fromEntries(
    trendingList.map((e) => MapEntry(e['symbol']!, e['name']!)),
  );
}
