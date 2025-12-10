import 'package:flutter/material.dart';
import '../models/stock_data.dart';
import '../models/stock_detail.dart';
import '../models/chart_data.dart';
import '../widgets/stock_detail.dart/overview_tab.dart';
import '../widgets/stock_detail.dart/chart_tab.dart';
import '../services/marketstack_service.dart';
import '../colors/colors_app.dart';

class StockDetailPage extends StatefulWidget {
  final StockData stockData;

  const StockDetailPage({super.key, required this.stockData});

  @override
  State<StockDetailPage> createState() => _StockDetailPageState();
}

class _StockDetailPageState extends State<StockDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  StockDetail? stockDetail;
  List<ChartData> chartData = [];
  bool isLoadingDetail = true;
  bool isLoadingChart = true;
  String? error;
  bool isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadStockData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Load Stock Data
  Future<void> _loadStockData() async {
    await Future.wait([_loadStockDetail(), _loadChartData()]);
  }

  // Load Stock Detail
  Future<void> _loadStockDetail() async {
    try {
      final detail = await MarketstackService.getStockDetail(
        widget.stockData.symbol,
      );
      setState(() {
        stockDetail = detail;
        isLoadingDetail = false;
      });
    } catch (e) {
      setState(() {
        error = 'Failed to load stock details';
        isLoadingDetail = false;
      });
    }
  }

  // Load Chart Data
  Future<void> _loadChartData() async {
    try {
      final data = await MarketstackService.getChartData(
        widget.stockData.symbol,
      );
      setState(() {
        chartData = data;
        isLoadingChart = false;
      });
    } catch (e) {
      setState(() {
        isLoadingChart = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Shows name and symbol of stock in the app bar
        backgroundColor: AppColors.primaryGreen400,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.stockData.symbol,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.stockData.name,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
        // Bookmark actions
        actions: [
          IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                isBookmarked = !isBookmarked;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${widget.stockData.symbol} added to watchlist',
                  ),
                  backgroundColor: AppColors.primaryGreen400,
                ),
              );
            },
          ),
        ],
        // Tabbar for Overview and Chart
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white,
          tabs: [Tab(text: 'Overview'), Tab(text: 'Chart')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          OverviewTab(
            stockData: widget.stockData,
            stockDetail: stockDetail,
            isLoading: isLoadingDetail,
            error: error,
          ),
          ChartTab(
            stockData: widget.stockData,
            chartData: chartData,
            isLoading: isLoadingChart,
          ),
        ],
      ),
    );
  }
}
