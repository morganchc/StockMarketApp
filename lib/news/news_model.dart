// Model for news articles data
class NewsArticle {
  final String title;
  final String url;
  final DateTime timePublished;
  final String bannerImage;
  final String source;
  final List<String> topics;
  final List<String> tickers;

  NewsArticle({
    required this.title,
    required this.url,
    required this.timePublished,
    required this.bannerImage,
    required this.source,
    required this.topics,
    required this.tickers,
  });

  // Function to parse the date string into a DateTime object
  static DateTime parseDate(String dateStr) {
    final year = int.parse(dateStr.substring(0, 4));
    final month = int.parse(dateStr.substring(4, 6));
    final day = int.parse(dateStr.substring(6, 8));
    final hour = int.parse(dateStr.substring(9, 11));
    final minute = int.parse(dateStr.substring(11, 13));
    final second = int.parse(dateStr.substring(13, 15));
    return DateTime(year, month, day, hour, minute, second);
  }

  // Function to convert json to NewsArticle object
  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    List<String> topicsList = [];

    // If topics is not null, sort them by relevance score
    if (json['topics'] != null) {
      final topicsDefault = (json['topics'] as List);

      topicsDefault.sort((a, b) {
        final double aScore =
            double.tryParse(a['relevance_score'] ?? '0') ?? 0.0;
        final double bScore =
            double.tryParse(b['relevance_score'] ?? '0') ?? 0.0;
        return bScore.compareTo(aScore);
      });

      // Map topics to lowercase and store in topicsList
      topicsList =
          (json['topics'] as List)
              .map(
                (topic) => (topic['topic'] as String).toLowerCase(),
              )
              .toList();
    }

    // Parse tickers list safely
    final List<String> tickerList = [];
    if (json['tickers'] != null) {
      // We assume tickers is a List<dynamic> that contains strings
      tickerList.addAll(List<String>.from(json['tickers']));
    }

    return NewsArticle(
      title: json['title'] ?? '',
      url: json['url'] ?? '',
      timePublished: parseDate(json['time_published']),
      bannerImage: json['banner_image'] ?? '',
      source: json['source'] ?? '',
      topics: topicsList,
      tickers: tickerList,
    );
  }
}
