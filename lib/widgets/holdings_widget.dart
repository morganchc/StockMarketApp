import 'package:flutter/material.dart';
import 'package:stockmarket/models/stock_data.dart';
import 'package:stockmarket/services/marketstack_service.dart';
import 'package:stockmarket/colors/colors_app.dart';
import '../screens/stock_detail_page.dart';

// Widget to display user's holdings
class YourHoldings extends StatefulWidget {
  const YourHoldings({super.key});

  @override
  State<YourHoldings> createState() => _YourHoldingsState();
}

class _YourHoldingsState extends State<YourHoldings> {
  List<HoldingData> holdings = [];
  bool isLoading = true;
  String? error;

  // User's holdings - symbol
  final Map<String, int> userHoldings = {
    'GOOGL': 1,
    'META': 1,
    'PYPL': 1,
    'IBM': 1,
    'SAP': 1,
    'MSFT': 1,
  };

  @override
  void initState() {
    super.initState();
    _loadHoldings();
  }

  Future<void> _loadHoldings() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      // Fetch stock data for each holding
      List<HoldingData> loadedHoldings = [];

      for (String symbol in userHoldings.keys) {
        try {
          // First try to get stock data from holdings service method
          final stockData = await MarketstackService.getHoldingsStocks();
          // Find the matching stock data for the current symbol
          final matchingStock = stockData.firstWhere(
            (stock) => stock.symbol == symbol,
            orElse: () => throw Exception('Stock not found'),
          );
          // If found, add the holding data object to the list with the number of shares owned
          loadedHoldings.add(
            HoldingData(
              stockData: matchingStock,
              sharesOwned: userHoldings[symbol]!,
            ),
          );
        } catch (e) {
          // If holdings service fails, use mock data
          print(
            'Failed to load $symbol from holdings service, using mock data',
          );
          loadedHoldings.add(
            HoldingData(
              stockData: _getMockStockData(symbol),
              sharesOwned: userHoldings[symbol]!,
            ),
          );
        }
      }
      // If holdings do not load, set error state
      setState(() {
        holdings = loadedHoldings;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = 'Failed to load holdings';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title with refresh button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your Holdings',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                  color: Colors.black,
                ),
              ),
              IconButton(
                onPressed: _loadHoldings,
                icon: Icon(Icons.refresh, color: AppColors.primaryGreen400),
              ),
            ],
          ),
        ),

        // Holdings container
        Container(
          height: 300,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: AppColors.background100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: _buildContent(),
        ),
      ],
    );
  }

  // Widget containing loading, error, or holdings list
  Widget _buildContent() {
    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primaryGreen400),
      );
    }
    // If error variable contains the error message, display this
    if (error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 48),
            const SizedBox(height: 16),
            Text(error!, style: TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadHoldings,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen400,
              ),
              child: Text('Retry', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    }
    // If holdings list is empty, display this
    if (holdings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.account_balance_wallet_outlined,
              color: AppColors.textHeading,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'No holdings found',
              style: TextStyle(color: AppColors.textHeading),
            ),
          ],
        ),
      );
    }
    // If holdings list is not empty, display this
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: holdings.length,
      itemBuilder: (context, index) {
        final holding = holdings[index];
        return _HoldingItem(holding: holding);
      },
    );
  }

  // Mock data for fallback
  StockData _getMockStockData(String symbol) {
    final mockPrices = {
      'GOOGL': 142.65,
      'META': 507.32,
      'PYPL': 58.74,
      'IBM': 195.43,
      'SAP': 65.82,
      'MSFT': 420.17,
    };

    final mockNames = {
      'GOOGL': 'Alphabet Inc.',
      'META': 'Meta Platforms Inc.',
      'PYPL': 'PayPal Holdings Inc.',
      'IBM': 'International Business Machines Corp.',
      'SAP': 'SAP SE',
      'MSFT': 'Microsoft Corporation',
    };

    final price = mockPrices[symbol] ?? 100.0;
    final change = (price * 0.02) - (price * 0.04);
    final changePercent = (change / price) * 100;

    return StockData(
      symbol: symbol,
      name: mockNames[symbol] ?? symbol,
      close: price,
      change: change,
      changePercent: changePercent,
      date: DateTime.now().toString().substring(0, 10),
      open: price - change,
      high: price + (price * 0.01),
      low: price - (price * 0.01),
      volume: 1000000,
      previousClose: price - change,
    );
  }
}

// Data class to hold stock data + shares owned
class HoldingData {
  final StockData stockData;
  final int sharesOwned;

  HoldingData({required this.stockData, required this.sharesOwned});

  // Calculate total value of this holding
  double get totalValue => stockData.close * sharesOwned;

  // Calculate total gain/loss
  double get totalGainLoss => stockData.change * sharesOwned;
}

// Widget to display individual holding
class _HoldingItem extends StatelessWidget {
  final HoldingData holding;

  const _HoldingItem({required this.holding});

  @override
  Widget build(BuildContext context) {
    final stock = holding.stockData;
    final isPositive = stock.changePercent >= 0;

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
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            // Stock info (left side)
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stock.symbol,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${holding.sharesOwned} ${holding.sharesOwned == 1 ? 'share' : 'shares'}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textHeading,
                    ),
                  ),
                ],
              ),
            ),

            // Price info (center)
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '\$${stock.close.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${isPositive ? '+' : ''}\$${holding.totalGainLoss.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: isPositive ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ),

            // Performance (right side)
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${holding.totalValue.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color:
                          isPositive
                              ? AppColors.primaryGreen50
                              : AppColors.accentPurple50,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${isPositive ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isPositive ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
