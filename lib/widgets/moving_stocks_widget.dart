import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart' show AppColors;
import 'package:stockmarket/models/moving_stocks.dart';
import 'package:stockmarket/services/alphavantage_service.dart';

// Widget to display moving stocks
class MovingStocksWidget extends StatefulWidget {
  const MovingStocksWidget({super.key});

  @override
  State<MovingStocksWidget> createState() => _MovingStocksWidgetState();
}

class _MovingStocksWidgetState extends State<MovingStocksWidget>
    with SingleTickerProviderStateMixin {
  // Tab controller for the moving stocks widget
  late TabController _tabController;
  final AlphaVantageService _api = AlphaVantageService();
  MovingStocksResponse? _data;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    // Controller with 3 tabs, while syncing animation with the tab bar
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {}); // Forces rebuild when tab changes
    });
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final json = await _api.fetchTopStocks();
      setState(() {
        // Saves the response data to the _data variable
        _data = MovingStocksResponse.fromJson(json);
        _loading = false;
      });
    } catch (e) {
      setState(() {
        // Saves the error message
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) return Center(child: Text("Error: $_error"));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primaryGreen400,
          labelColor: AppColors.primaryGreen400,
          unselectedLabelColor: AppColors.textTitle,
          tabs: const [
            Tab(text: 'Most Active'),
            Tab(text: 'Top Gainers'),
            Tab(text: 'Top Losers'),
          ],
        ),
        const SizedBox(height: 16),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: _buildTabContent(),
        ),
      ],
    );
  }

  Widget _buildTabContent() {
    // If data is not loaded, show a loading indicator
    if (_data == null) return const SizedBox.shrink();

    // Get the current list of stocks based on the selected tab
    final List<MovingStocks> currentList;
    switch (_tabController.index) {
      case 0:
        currentList = _data!.mostActive;
        break;
      case 1:
        currentList = _data!.topGainers;
        break;
      case 2:
        currentList = _data!.topLosers;
        break;
      default:
        currentList = [];
    }

    return _buildTable(currentList);
  }

  Widget _buildTable(List<MovingStocks> stocks) {
    // Build a table with the stocks data
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 2,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: DataTable(
          headingRowHeight: 40,
          dataRowMinHeight: 40,
          dataRowMaxHeight: 40,
          columnSpacing: 24,
          columns: const [
            DataColumn(label: Text('Symbol')),
            DataColumn(label: Text('Price')),
            DataColumn(label: Text('% Change')),
          ],
          // Build the rows for the table
          rows:
              stocks.take(5).map((stock) {
                final isUp = !stock.changePercentage.startsWith('-');
                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        stock.ticker,
                        style: TextStyle(
                          color: AppColors.textTitle,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    DataCell(Text(stock.price)),
                    DataCell(
                      Text(
                        stock.changePercentage,
                        style: TextStyle(
                          color: isUp ? Colors.green : Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
        ),
      ),
    );
  }
}
