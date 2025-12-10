// Data we want to fetch for displaying on the chart
class ChartData {
  final DateTime date;
  final double open;
  final double high;
  final double low;
  final double close;
  final int volume;
  // All data must be required in the chart
  ChartData({
    required this.date,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
  });
  // Method to convert values from the required fields from json to a valid Dart format and avoid errors
  factory ChartData.fromJson(Map<String, dynamic> json) {
    return ChartData(
      date: DateTime.parse(json['date']),
      open: (json['open'] ?? 0.0).toDouble(),
      high: (json['high'] ?? 0.0).toDouble(),
      low: (json['low'] ?? 0.0).toDouble(),
      close: (json['close'] ?? 0.0).toDouble(),
      volume: (json['volume'] ?? 0).toInt(),
    );
  }
}
