// Basic real-time trading information about a stock
class StockData {
  final String symbol;
  final String name;
  final double open;
  final double high;
  final double low;
  final double close;
  final double volume;
  final double change;
  final double changePercent;
  final double previousClose;
  final String date;

  // Additional metrics that can be added as optional with defaults
  final double adjHigh;
  final double adjLow;
  final double adjClose;
  final double adjOpen;
  final double adjVolume;
  final double splitFactor;
  final double dividend;
  final String exchangeCode;
  final String assetType;
  final String priceCurrency;
  final String exchange;

  // Constructor defining what is required to display for the stock information
  StockData({
    required this.symbol,
    required this.name,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
    required this.change,
    required this.changePercent,
    required this.previousClose,
    required this.date,
    // Optional fields with defaults
    this.adjHigh = 0.0,
    this.adjLow = 0.0,
    this.adjClose = 0.0,
    this.adjOpen = 0.0,
    this.adjVolume = 0.0,
    this.splitFactor = 1.0,
    this.dividend = 0.0,
    this.exchangeCode = '',
    this.assetType = 'Stock',
    this.priceCurrency = 'usd',
    this.exchange = '',
  });

  // boolean value to calculate if stock is up or down
  bool get isPositive => change >= 0;

  // Converts json format to Dart and calculates change & change percentage, while handling null values correctly
  factory StockData.fromJson(Map<String, dynamic> json) {
    final close = (json['close'] as num?)?.toDouble() ?? 0.0;
    final open = (json['open'] as num?)?.toDouble() ?? 0.0;
    final previousClose = (json['previous_close'] as num?)?.toDouble() ?? close;
    final change = close - previousClose;
    final changePercent =
        previousClose != 0 ? (change / previousClose) * 100 : 0.0;

    return StockData(
      symbol: json['symbol'] as String? ?? '',
      name: json['name'] as String? ?? '',
      open: open,
      high: (json['high'] as num?)?.toDouble() ?? 0.0,
      low: (json['low'] as num?)?.toDouble() ?? 0.0,
      close: close,
      volume: (json['volume'] as num?)?.toDouble() ?? 0.0,
      change: change,
      changePercent: changePercent,
      previousClose: previousClose,

      // Other fields
      adjHigh: (json['adj_high'] as num?)?.toDouble() ?? 0.0,
      adjLow: (json['adj_low'] as num?)?.toDouble() ?? 0.0,
      adjClose: (json['adj_close'] as num?)?.toDouble() ?? 0.0,
      adjOpen: (json['adj_open'] as num?)?.toDouble() ?? 0.0,
      adjVolume: (json['adj_volume'] as num?)?.toDouble() ?? 0.0,
      splitFactor: (json['split_factor'] as num?)?.toDouble() ?? 1.0,
      dividend: (json['dividend'] as num?)?.toDouble() ?? 0.0,
      exchangeCode: json['exchange_code'] as String? ?? '',
      assetType: json['asset_type'] as String? ?? 'Stock',
      priceCurrency: json['price_currency'] as String? ?? 'usd',
      exchange: json['exchange'] as String? ?? '',
      date: json['date'] ?? '',
    );
  }
}
