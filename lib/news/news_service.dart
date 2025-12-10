import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:stockmarket/news/news_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class NewsService {
  // get API key from .env file
  static final String _apiKey = dotenv.env['ALPHA_API_KEY'] ?? '';
  static const String _baseUrl = 'https://www.alphavantage.co/query';

  // cache key and expiry time
  static const String _cacheKey = 'news_cache';
  static const String _cacheTimestampKey = 'news_cache_timestamp';
  // the cache data will be valid for 24 hours
  static const Duration cacheValidity = Duration(hours: 24);

  // Fetch news from the alpha vantage api
  static Future<List<NewsArticle>> fetchNews({
    String? category, // filter by topic
    int limit = 500, // the max number of articles to fetch
    String sort = 'LATEST', // sorting order
    bool useCache =
        true, // whether to use the chace data before feching news from the api
  }) async {
    // 1. check if the API key excist, else throw error
    if (_apiKey.isEmpty) {
      throw Exception(
        'API key not found. Make sure it is in the .env file.',
      );
    }

    // 2. Get instance of shared preference to access local cache storage
    final prefs = await SharedPreferences.getInstance();

    // 3. If cache data exist, load cached news if valid
    if (useCache) {
      final cachedData = prefs.getString(_cacheKey);
      final cacheTimeStamp = prefs.getInt(_cacheTimestampKey);

      if (cachedData != null && cacheTimeStamp != null) {
        // calculate how old the cached data is
        final cacheAge =
            DateTime.now().millisecondsSinceEpoch - cacheTimeStamp;
        if (cacheAge < cacheValidity.inMilliseconds) {
          // cache data is valid -> return cached news
          final jsonBody = json.decode(cachedData);
          final List<dynamic> articlesJson = jsonBody['feed'];
          return articlesJson
              .map((json) => NewsArticle.fromJson(json))
              .toList();
        }
      }
    }

    // 4. If no cache data -> fetch new news
    try {
      final queryParameters = {
        'function': 'NEWS_SENTIMENT',
        'apikey': _apiKey,
        'limit': limit.toString(),
        'sort': sort,
      };

      // add 'topics' parameter only if the category is provided
      if (category != null && category.toLowerCase() != 'all') {
        queryParameters['topics'] = category.toLowerCase();
      }

      final uri = Uri.parse(
        _baseUrl,
      ).replace(queryParameters: queryParameters);

      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final jsonBody = json.decode(response.body);

        if (!jsonBody.containsKey('feed')) {
          if (jsonBody.containsKey('Note')) {
            print('Rate limit hit or Note: ${jsonBody['Note']}');

            if (prefs.containsKey(_cacheKey)) {
              final cachedData = prefs.getString(_cacheKey)!;
              final cachedJson = json.decode(cachedData);
              final List<dynamic> articlesJson = cachedJson['feed'];
              return articlesJson
                  .map((json) => NewsArticle.fromJson(json))
                  .toList();
            }
            return [];
          } else if (jsonBody.containsKey('Error Message')) {
            print('API error: ${jsonBody['Error Message']}');
            return [];
          } else if (jsonBody.containsKey('Information')) {
            print('API info: ${jsonBody['Information']}');
            return [];
          } else {
            print('Unexpected API response: $jsonBody');
            return [];
          }
        }

        await prefs.setString(_cacheKey, response.body);
        await prefs.setInt(
          _cacheTimestampKey,
          DateTime.now().millisecondsSinceEpoch,
        );

        final List<dynamic> articlesJson = jsonBody['feed'];

        return articlesJson
            .map((json) => NewsArticle.fromJson(json))
            .toList();
      } else {
        print('Failed to load news: ${response.statusCode}');
        if (prefs.containsKey(_cacheKey)) {
          final cachedData = prefs.getString(_cacheKey)!;
          final cachedJson = json.decode(cachedData);
          final List<dynamic> articlesJson = cachedJson['feed'];
          return articlesJson
              .map((json) => NewsArticle.fromJson(json))
              .toList();
        }
        return [];
      }
    } catch (e) {
      print('Exception in fetchNews: $e');
      if (prefs.containsKey(_cacheKey)) {
        final cachedData = prefs.getString(_cacheKey)!;
        final cachedJson = json.decode(cachedData);
        final List<dynamic> articlesJson = cachedJson['feed'];
        return articlesJson
            .map((json) => NewsArticle.fromJson(json))
            .toList();
      }
      return [];
    }
  }
}
