import '../screens/stock_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:stockmarket/models/stock_data.dart';
import 'package:stockmarket/services/marketstack_service.dart';
import 'package:stockmarket/colors/colors_app.dart';

class TrendingStocksWidget extends StatefulWidget {
  const TrendingStocksWidget({super.key});

  @override
  State<TrendingStocksWidget> createState() => _TrendingStocksWidgetState();
}

class _TrendingStocksWidgetState extends State<TrendingStocksWidget> {
  // Holds the data to fetch
  List<StockData> trendingStocks = [];
  // Loads data
  bool isLoading = true;
  // Displays error in fetching data if it happens
  String? error;

  @override
  void initState() {
    super.initState();
    _loadTrendingStocks();
  }

  Future<void> _loadTrendingStocks() async {
    try {
      setState(() {
        // Shows loading sign
        isLoading = true;
        // Clears previous errors, if any
        error = null;
      });

      final stocks = await MarketstackService.getTrendingStocks();

      setState(() {
        // Stores the data for stocks
        trendingStocks = stocks;
        // Hides loading sign
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        // Catches errors
        error = 'Failed to load trending stocks';
        // Hides loading sign
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title with refresher icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Trending Stocks',
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              IconButton(
                onPressed: _loadTrendingStocks,
                icon: Icon(Icons.refresh, color: AppColors.primaryGreen400),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Content area with list of trending stocks
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  // Widget that Builds the content based on loading state, error, or data
  // If loading, shows a progress indicator
  Widget _buildContent() {
    if (isLoading) {
      return Container(
        height: 200,
        child: Center(
          child: CircularProgressIndicator(color: AppColors.primaryGreen400),
        ),
      );
    }
    // If there's an error, shows an error message with a retry button
    if (error != null) {
      return Container(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 48),
              const SizedBox(height: 8),
              Text(error!, style: TextStyle(color: Colors.red)),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _loadTrendingStocks,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen400,
                ),
                child: Text('Retry', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );
    }
    // If there are no trending stocks, shows a message indicating that there are none
    if (trendingStocks.isEmpty) {
      return Container(
        height: 200,
        child: Center(
          child: Text(
            'No trending stocks available',
            style: TextStyle(color: AppColors.textHeading),
          ),
        ),
      );
    }
    // If data is available, builds a list view of trending stocks
    return ListView.separated(
      // Takes space needed
      shrinkWrap: true,
      // Disables scrolling since it's inside a scrollable parent
      physics: const NeverScrollableScrollPhysics(),
      itemCount: trendingStocks.length,
      separatorBuilder:
          (context, index) => Divider(color: Colors.grey, height: 1),
      // Builds each stock item
      itemBuilder: (context, index) {
        final stock = trendingStocks[index];
        return _StockListItem(stock: stock);
      },
    );
  }
}

// Widget that represents each stock item in the list: displays stock symbol, name, price, and change percentage
class _StockListItem extends StatelessWidget {
  final StockData stock;

  const _StockListItem({required this.stock});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        backgroundColor: AppColors.primaryGreen50,
        child: Text(
          stock.symbol.substring(0, 1),
          style: TextStyle(
            color: AppColors.primaryGreen500,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        stock.symbol,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textHeading,
        ),
      ),
      subtitle: Text(
        stock.name,
        style: TextStyle(color: AppColors.textHeading, fontSize: 12),
        maxLines: 1,
        // Ensures the text does not overflow
        overflow: TextOverflow.ellipsis,
      ),
      // Widget to display after the title and subtitle; displays stock price and change percentage as string
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Displays the stock's closing price
          Text(
            '\$${stock.close.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.textHeading,
            ),
          ),
          const SizedBox(height: 2),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color:
                  stock.isPositive
                      ? AppColors.background50
                      : AppColors.background100,
              borderRadius: BorderRadius.circular(4),
            ),
            // Displays the change percentage with a sign (+/-) and color based on whether it's positive or negative
            child: Text(
              '${stock.isPositive ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%',
              style: TextStyle(
                color: stock.isPositive ? Colors.green : Colors.red,
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
      onTap: () {
        // Navigate to stock detail screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StockDetailPage(stockData: stock),
          ),
        );
      },
    );
  }
}
