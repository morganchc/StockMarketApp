import '../screens/stock_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:stockmarket/models/stock_data.dart';
import 'package:stockmarket/services/marketstack_service.dart';
import 'package:stockmarket/colors/colors_app.dart';

class WatchlistWidget extends StatefulWidget {
  const WatchlistWidget({super.key});

  @override
  State<WatchlistWidget> createState() => _WatchlistWidgetState();
}

class _WatchlistWidgetState extends State<WatchlistWidget> {
  List<StockData> watchlistStocks = [];
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _loadWatchlistStocks();
  }

  Future<void> _loadWatchlistStocks() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final stocks = await MarketstackService.getWatchlistStocks();

      setState(() {
        watchlistStocks = stocks;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = 'Failed to load watchlist';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and refresh button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your Watchlist',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  onPressed: _loadWatchlistStocks,
                  icon: Icon(Icons.refresh, color: AppColors.primaryGreen400),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Horizontal scrolling content
          SizedBox(
            height: 120, // Fixed height for circular items
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  // Widget to build the spaces for each stock in the watchlist, while handling loading and error states
  Widget _buildContent() {
    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primaryGreen400),
      );
    }

    if (error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 32),
            const SizedBox(height: 8),
            Text(error!, style: TextStyle(color: Colors.red, fontSize: 14)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _loadWatchlistStocks,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen400,
              ),
              child: Text('Retry', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    }

    if (watchlistStocks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bookmark_border, color: AppColors.textHeading, size: 32),
            const SizedBox(height: 8),
            Text(
              'Your watchlist is empty',
              style: TextStyle(color: AppColors.textHeading),
            ),
          ],
        ),
      );
    }
    // If watchlist stocks are available, build the horizontal list view
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      itemCount: watchlistStocks.length,
      itemBuilder: (context, index) {
        final stock = watchlistStocks[index];
        return Padding(
          padding: EdgeInsets.only(
            right: index == watchlistStocks.length - 1 ? 0 : 20,
          ),
          child: _WatchlistItem(stock: stock),
        );
      },
    );
  }
}

// Individual watchlist item widget: displays stock logo and symbol
class _WatchlistItem extends StatelessWidget {
  final StockData stock;
  // Constructor to receive stock data
  const _WatchlistItem({required this.stock});

  @override
  Widget build(BuildContext context) {
    // GestureDetector to handle taps on the stock item
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StockDetailPage(stockData: stock),
          ),
        );
      },
      child: Container(
        width: 80,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Circular logo container
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    spreadRadius: 1,
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(child: _getStockLogo(stock.symbol)),
            ),
            const SizedBox(height: 12),

            // Stock symbol
            Text(
              stock.symbol,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textHeading,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _getStockLogo(String symbol) {
    // Return company logo images
    switch (symbol) {
      case 'SHOP':
        return Image.asset(
          'assets/images/logos_shopify.png',
          width: 35,
          height: 35,
          fit: BoxFit.contain,
        );

      case 'TSLA':
        return Image.asset(
          'assets/images/lineicons_tesla.png',
          width: 35,
          height: 35,
          fit: BoxFit.none,
        );

      case 'AAPL':
        return Image.asset(
          'assets/images/watchlist icons (apple).png',
          width: 35,
          height: 35,
          fit: BoxFit.contain,
        );

      case 'AMZN':
        return Image.asset(
          'assets/images/watchlist icons (amazon).png',
          width: 35,
          height: 35,
          fit: BoxFit.contain,
        );

      case 'INTC':
        return Image.asset(
          'assets/images/watchlist icons (intel).png',
          width: 35,
          height: 35,
          fit: BoxFit.contain,
        );
      default:
        // Fallback: First letter of symbol, in case no logo is available
        return Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen400,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Text(
              symbol.substring(0, 1),
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
    }
  }
}
