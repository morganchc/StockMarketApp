// Information about the company itself
class StockDetail {
  final String symbol;
  final String name;
  final String? exchange;
  final String? currency;
  final String? country;
  final String? type;
  final double? marketCap;
  final String? website;
  final String? description;
  final String? ceo;
  final String? sector;
  final String? industry;

  StockDetail({
    required this.symbol,
    required this.name,
    this.exchange,
    this.currency,
    this.country,
    this.type,
    this.marketCap,
    this.website,
    this.description,
    this.ceo,
    this.sector,
    this.industry,
  });

  // Returns the required fields and available optional fields by converting from json to Dart
  factory StockDetail.fromJson(Map<String, dynamic> json) {
    return StockDetail(
      symbol: json['symbol'] ?? '',
      name: json['name'] ?? '',
      exchange: json['stock_exchange']?['name'],
      currency: json['stock_exchange']?['currency'],
      country: json['stock_exchange']?['country'],
      type: json['stock_exchange']?['type'],
      marketCap: json['market_cap']?.toDouble(),
      website: json['website'],
      description: json['description'],
      ceo: json['ceo'],
      sector: json['sector'],
      industry: json['industry'],
    );
  }
}
