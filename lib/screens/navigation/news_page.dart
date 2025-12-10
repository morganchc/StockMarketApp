import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart';
import 'package:stockmarket/news/news_item.dart';
import 'package:stockmarket/news/news_model.dart';
import 'package:stockmarket/news/news_service.dart';

// Filter options for the news list
enum NewsFilter { all, stocks, crypto, technology, ipo }

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  late Future<List<NewsArticle>> _newsFuture;
  // hold the original and giltered news
  List<NewsArticle> _allArticles = []; // to hold all news fetched
  List<NewsArticle> _filteredArticles = [];
  // the selected filter (default is 'all')
  NewsFilter _selectedFilter = NewsFilter.all;

  // the user's search term in the search box
  String _searchTerm = '';

  @override
  void initState() {
    super.initState();
    _newsFuture = NewsService.fetchNews().then((data) {
      _allArticles = data; // save all the articles
      _filteredArticles = _applyFilters();
      return data;
    });
  }

  // ================== Filter ==========================

  // Filter the articles based on the topic
  List<NewsArticle> _filterArticles(NewsFilter filter) {
    if (filter == NewsFilter.all) return _allArticles;
    final Map<NewsFilter, List<String>> filterKeywords = {
      NewsFilter.stocks: ['financial markets', 'earnings'],
      NewsFilter.crypto: ['blockchain'],
      NewsFilter.technology: ['tech', 'technology'],
      NewsFilter.ipo: ['ipo'],
    };
    // Get the keywords for the selected filter
    final keywords = filterKeywords[filter] ?? [];

    // return the articles that match the topic
    return _allArticles.where((article) {
      return article.topics.any(
        (topic) => keywords.any((keyword) => topic.contains(keyword)),
      );
    }).toList();
  }

  // topic + search filter
  List<NewsArticle> _applyFilters() {
    final filteredByTopic = _filterArticles(_selectedFilter);

    // if user typed nothing, then return the filter by topic
    if (_searchTerm.isEmpty) return filteredByTopic;

    // otherwise, filter by matching the title with the search term
    return filteredByTopic.where((article) {
      return article.title.toLowerCase().contains(
        _searchTerm.toLowerCase(),
      );
    }).toList();
  }

  // call when user taps a different filter button
  void _onFilterChanged(NewsFilter newFilter) {
    setState(() {
      _selectedFilter = newFilter;
      _filteredArticles = _applyFilters();
    });
  }

  // call when the user types in the search box
  void _onSearchChanged(String value) {
    setState(() {
      _searchTerm = value;
      _filteredArticles = _applyFilters();
    });
  }

  // ================== User Interface =======================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _AppBar(),

      backgroundColor: AppColors.background100,

      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              // Text(
              const SizedBox(height: 15),

              // Search field
              SearchBox(onChanged: _onSearchChanged),

              SizedBox(height: 15),

              // Buttons Row
              ButtonsRow(
                selectedFilter: _selectedFilter,
                onFilterChanged: _onFilterChanged,
              ),

              const SizedBox(height: 10),

              // News list section
              Expanded(
                child: FutureBuilder<List<NewsArticle>>(
                  future: _newsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    } else {
                      return RefreshIndicator(
                        onRefresh: () async {
                          final refreshed =
                              await NewsService.fetchNews();
                          setState(() {
                            _allArticles = refreshed;
                            _filteredArticles = _filterArticles(
                              _selectedFilter,
                            );
                            _newsFuture = Future.value(refreshed);
                          });
                        },
                        child: () {
                          if (snapshot.hasError) {
                            return ListView(
                              physics:
                                  const AlwaysScrollableScrollPhysics(),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Text(
                                    'Error: ${snapshot.error}\nPull down to retry.',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            );
                          } else if (!snapshot.hasData ||
                              snapshot.data!.isEmpty) {
                            return ListView(
                              physics:
                                  const AlwaysScrollableScrollPhysics(),
                              children: const [
                                Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Text(
                                    'No news found.',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            );
                          } else if (_filteredArticles.isEmpty) {
                            return ListView(
                              physics:
                                  const AlwaysScrollableScrollPhysics(),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Text(
                                    'No News found for "{_selectedFilter.name}".',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return ListView.builder(
                              physics:
                                  const AlwaysScrollableScrollPhysics(),
                              itemCount: _filteredArticles.length,
                              itemBuilder: (context, index) {
                                return NewsItem(
                                  article: _filteredArticles[index],
                                );
                              },
                            );
                          }
                        }(),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===================== Widget ========================

// App Bar Widget
class _AppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AppBar();

  // override the height of appbar
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primaryGreen400,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppColors.textTitle),
      automaticallyImplyLeading: false,

      centerTitle: true,
      title: const Text(
        'Current News',
        style: TextStyle(
          color: AppColors.accentPurple50,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }
}

// Search Box Widget
class SearchBox extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const SearchBox({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 360,
      height: 35,
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          // search icon
          prefixIcon: const Icon(
            Icons.search,
            color: Color(0xff9EA8A8),
          ),
          // hint text
          contentPadding: EdgeInsets.symmetric(vertical: 5),
          hintText: 'Search',
          hintStyle: TextStyle(color: Color(0xff859292)),
          // border
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Color(0xFF859292)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Color(0xff014B3F)),
          ),
        ),
      ),
    );
  }
}

// Buttons Row Widget
class ButtonsRow extends StatelessWidget {
  final NewsFilter selectedFilter;
  final ValueChanged<NewsFilter> onFilterChanged;

  const ButtonsRow({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  // labels for each filter
  static const Map<NewsFilter, String> labels = {
    NewsFilter.all: 'All',
    NewsFilter.stocks: 'Stocks',
    NewsFilter.crypto: 'Crypto',
    NewsFilter.technology: 'Technology',
    NewsFilter.ipo: 'IPO',
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: labels.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final filter = labels.keys.elementAt(index);
          final isSelected = filter == selectedFilter;

          return TextButton(
            style: TextButton.styleFrom(
              backgroundColor:
                  isSelected ? Color(0xff027C68) : Colors.white,
              foregroundColor:
                  isSelected ? Colors.white : Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => onFilterChanged(filter),
            child: Text(labels[filter]!),
          );
        },
      ),
    );
  }
}
