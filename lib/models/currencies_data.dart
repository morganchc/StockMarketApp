// Currencies data we want to fetch for displaying on the table
class CurrencyData {
  final String symbol;
  final double price;
  final double changePercent;

  // Required fields for the currency data
  CurrencyData({
    required this.symbol,
    required this.price,
    required this.changePercent,
  });

  // Factory constructor to create a CurrencyData object from a time series
  factory CurrencyData.fromTimeSeries(
    String from,
    String to,
    Map<String, dynamic> json,
  ) {
    final timeSeries = json['Time Series FX (Daily)'];
    if (timeSeries == null || timeSeries.isEmpty) {
      throw Exception('Missing or empty time series data for $from/$to');
    }
    // Get the latest entry from the time series
    final latestEntry = (timeSeries as Map<String, dynamic>).entries.first;
    final latestValues = latestEntry.value as Map<String, dynamic>;

    // Get the price and open values from the latest entry
    final price = double.parse(latestValues['4. close']);
    final open = double.parse(latestValues['1. open']);
    final changePercent = ((price - open) / open) * 100;

    // Return the CurrencyData object
    return CurrencyData(
      symbol: '$from/$to',
      price: price,
      changePercent: changePercent,
    );
  }
}
