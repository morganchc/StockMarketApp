// Data for the moving stocks we want to fetch
class MovingStocks {
  final String ticker;
  final String price;
  final String changePercentage;

  // Required data for the moving stocks
  MovingStocks({
    required this.ticker,
    required this.price,
    required this.changePercentage,
  });

  // Factory constructor to create a MovingStocks object from a json
  factory MovingStocks.fromJson(Map<String, dynamic> json) {
    return MovingStocks(
      ticker: json['ticker'] ?? '',
      price: json['price'] ?? '',
      changePercentage: json['change_percentage'] ?? '',
    );
  }
}

// Response data for the moving stocks: this is how we will sort and name them
class MovingStocksResponse {
  final List<MovingStocks> mostActive;
  final List<MovingStocks> topGainers;
  final List<MovingStocks> topLosers;

  MovingStocksResponse({
    required this.mostActive,
    required this.topGainers,
    required this.topLosers,
  });

  // Factory constructor to create a MovingStocksResponse object from a json
  factory MovingStocksResponse.fromJson(Map<String, dynamic> json) {
    List<MovingStocks> parseStockList(List<dynamic> stockList) {
      return stockList.map((stock) => MovingStocks.fromJson(stock)).toList();
    }

    return MovingStocksResponse(
      mostActive: parseStockList(json['most_actively_traded'] ?? []),
      topGainers: parseStockList(json['top_gainers'] ?? []),
      topLosers: parseStockList(json['top_losers'] ?? []),
    );
  }
}
