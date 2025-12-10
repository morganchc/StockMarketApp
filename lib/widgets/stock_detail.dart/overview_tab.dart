import 'package:flutter/material.dart';
import '../../models/stock_data.dart';
import '../../models/stock_detail.dart';
import '../../colors/colors_app.dart';
import 'info_card.dart';
import 'detail_row.dart';

// OverviewTab widget inside stock detail page
class OverviewTab extends StatelessWidget {
  final StockData stockData;
  final StockDetail? stockDetail;
  final bool isLoading;
  final String? error;

  const OverviewTab({
    super.key,
    required this.stockData,
    this.stockDetail,
    required this.isLoading,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primaryGreen400, AppColors.primaryGreen300],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Price',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${stockData.close.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color:
                            stockData.isPositive
                                ? AppColors.background50
                                : AppColors.background50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color:
                              stockData.isPositive ? Colors.grey : Colors.grey,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            stockData.isPositive
                                ? Icons.trending_up
                                : Icons.trending_down,
                            color:
                                stockData.isPositive
                                    ? Colors.green
                                    : Colors.red,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${stockData.isPositive ? '+' : ''}${stockData.changePercent.toStringAsFixed(2)}%',
                            style: TextStyle(
                              color:
                                  stockData.isPositive
                                      ? Colors.green
                                      : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${stockData.isPositive ? '+' : ''}\$${stockData.change.toStringAsFixed(2)} today',
                  style: TextStyle(
                    color:
                        stockData.isPositive
                            ? AppColors.primaryGreen100
                            : Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Market Data Section
          _buildMarketDataSection(),

          const SizedBox(height: 24),

          // Trading Information
          _buildTradingInfoSection(),

          const SizedBox(height: 24),

          // Stock Details
          if (isLoading)
            Container(
              height: 200,
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryGreen400,
                ),
              ),
            )
          else if (error != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(error!, style: TextStyle(color: Colors.red)),
            )
          else if (stockDetail != null)
            _buildStockDetails(context, stockDetail!)
          else
            Container(
              padding: const EdgeInsets.all(16),
              child: Text('No additional details available'),
            ),
        ],
      ),
    );
  }

  // Builds the market data section with today's trading information
  Widget _buildMarketDataSection() {
    return Container(
      padding: const EdgeInsets.all(16),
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
      // Title of section
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.show_chart,
                color: AppColors.primaryGreen400,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Today\'s Trading Information',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textHeading,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Today's trading data
          Row(
            children: [
              Expanded(
                // Open price card
                child: _buildMarketDataCard(
                  'Open',
                  '\$${stockData.open.toStringAsFixed(2)}',
                  Icons.play_circle_outline,
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                // Previous close price card
                child: _buildMarketDataCard(
                  'Previous Close',
                  '\$${stockData.previousClose.toStringAsFixed(2)}',
                  Icons.history,
                  Colors.grey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                // Day high price card
                child: _buildMarketDataCard(
                  'Day High',
                  '\$${stockData.high.toStringAsFixed(2)}',
                  Icons.arrow_upward,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                // Day low price card
                child: _buildMarketDataCard(
                  'Day Low',
                  '\$${stockData.low.toStringAsFixed(2)}',
                  Icons.arrow_downward,
                  Colors.red,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                // Volume card
                child: _buildMarketDataCard(
                  'Volume',
                  _formatVolume(stockData.volume),
                  Icons.bar_chart,
                  AppColors.primaryGreen400,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                // Day range card
                child: _buildMarketDataCard(
                  'Day Range',
                  '\$${(stockData.high - stockData.low).toStringAsFixed(2)}',
                  Icons.height,
                  Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget to display the trading information section
  Widget _buildTradingInfoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: AppColors.primaryGreen400,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Trading Information',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textHeading,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          DetailRow('Symbol', stockData.symbol),
          if (stockData.exchangeCode.isNotEmpty)
            DetailRow('Exchange', stockData.exchangeCode),
          if (stockData.exchange.isNotEmpty)
            DetailRow('Exchange Code', stockData.exchange),
          DetailRow('Asset Type', stockData.assetType),
          DetailRow('Currency', stockData.priceCurrency.toUpperCase()),

          // Show dividend info if applicable
          if (stockData.dividend > 0) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.monetization_on, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Dividend: \$${stockData.dividend.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],

          // Show split factor if not 1.0
          if (stockData.splitFactor != 1.0) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.call_split, color: Colors.blue, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Split Factor: ${stockData.splitFactor}',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Widget to display the market data card
  Widget _buildMarketDataCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textHeading.withValues(alpha: 0.8),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // Helper function to format volume
  String _formatVolume(double volume) {
    if (volume >= 1000000000) {
      // Format volume in billions
      return '${(volume / 1000000000).toStringAsFixed(1)}B';
    } else if (volume >= 1000000) {
      // Format volume in millions
      return '${(volume / 1000000).toStringAsFixed(1)}M';
    } else if (volume >= 1000) {
      // Format volume in thousands
      return '${(volume / 1000).toStringAsFixed(1)}K';
    }
    return volume.toStringAsFixed(0);
  }

  // Widget to display the company's information in stock detail page
  Widget _buildStockDetails(BuildContext context, StockDetail detail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Company Information',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textHeading,
          ),
        ),
        const SizedBox(height: 24),

        // Info Cards
        if (detail.description != null) ...[
          InfoCard(
            title: 'About',
            content: detail.description!,
            icon: Icons.info_outline,
          ),
          const SizedBox(height: 24),
        ],

        InfoCard(
          title: 'Company Details',
          content: '',
          icon: Icons.business,
          child: Column(
            children: [
              if (detail.exchange != null)
                DetailRow('Exchange', detail.exchange!),
              if (detail.currency != null)
                DetailRow('Currency', detail.currency!),
              if (detail.country != null) DetailRow('Country', detail.country!),
              if (detail.sector != null) DetailRow('Sector', detail.sector!),
              if (detail.industry != null)
                DetailRow('Industry', detail.industry!),
              if (detail.ceo != null) DetailRow('CEO', detail.ceo!),
            ],
          ),
        ),

        // Website button (not functional)
        if (detail.website != null) ...[
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Opening ${detail.website}')),
                );
              },
              icon: Icon(Icons.language),
              label: Text('Visit Website'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryGreen400,
                side: BorderSide(color: AppColors.primaryGreen400),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ],
    );
  }
}
