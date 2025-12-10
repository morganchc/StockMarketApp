import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../models/stock_data.dart';
import '../../models/chart_data.dart';
import '../../colors/colors_app.dart';
import 'price_point.dart';
import 'stat_card.dart';

// ChartTab widget inside stock detail page
class ChartTab extends StatefulWidget {
  final StockData stockData;
  final List<ChartData> chartData;
  final bool isLoading;

  const ChartTab({
    super.key,
    required this.stockData,
    required this.chartData,
    required this.isLoading,
  });

  @override
  State<ChartTab> createState() => _ChartTabState();
}

// ChartTab starts with line graph as default
class _ChartTabState extends State<ChartTab> {
  bool showCandlestick = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Price Chart',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textHeading,
                ),
              ),
              // Toggle between line and candlestick graph
              if (widget.chartData.isNotEmpty)
                ToggleButtons(
                  borderRadius: BorderRadius.circular(8),
                  selectedBorderColor: AppColors.primaryGreen400,
                  selectedColor: Colors.white,
                  fillColor: AppColors.primaryGreen400,
                  color: AppColors.primaryGreen400,
                  constraints: const BoxConstraints(
                    minHeight: 32,
                    minWidth: 60,
                  ),
                  // isSelected to determine which button is selected
                  isSelected: [!showCandlestick, showCandlestick],
                  onPressed: (int index) {
                    setState(() {
                      showCandlestick = index == 1;
                    });
                  },
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text('Line', style: TextStyle(fontSize: 12)),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text('Candle', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 16),

          // Loading indicator
          if (widget.isLoading)
            Container(
              height: 300,
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryGreen400,
                ),
              ),
            )
          // If chart data is empty, show chart data is unavailable
          else if (widget.chartData.isEmpty)
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.show_chart,
                      size: 64,
                      color: AppColors.primaryGreen400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Chart data unavailable',
                      style: TextStyle(color: AppColors.textHeading),
                    ),
                  ],
                ),
              ),
            )
          // If chart data is not empty, show chart
          else
            _buildChart(),

          const SizedBox(height: 24),

          // Build statistics if chart data is not empty
          if (widget.chartData.isNotEmpty) _buildStatistics(),

          const SizedBox(height: 24),

          // Build data table if chart data is not empty
          if (widget.chartData.isNotEmpty) _buildDataTable(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // Widget to build the container of the chart
  Widget _buildChart() {
    return Container(
      height: 350,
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${widget.stockData.symbol} Price Movement',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textHeading,
                  fontSize: 14,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen400,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '7 Days',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Candlestick or line chart
          Expanded(
            child:
                showCandlestick ? _buildCandlestickChart() : _buildLineChart(),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // 7D Low
              PricePoint(
                label: '7D Low',
                value:
                    // Reduce operation: finds the lowest value in the list
                    '\$${widget.chartData.map((e) => e.low).reduce((a, b) => a < b ? a : b).toStringAsFixed(2)}',
                color: Colors.red,
                icon: Icons.arrow_downward,
              ),
              PricePoint(
                label: 'Current',
                value: '\$${widget.stockData.close.toStringAsFixed(2)}',
                color: widget.stockData.isPositive ? Colors.green : Colors.red,
                icon:
                    widget.stockData.isPositive
                        ? Icons.trending_up
                        : Icons.trending_down,
              ),
              PricePoint(
                label: '7D High',
                value:
                    // Reduce operation: finds the highest value in the list
                    '\$${widget.chartData.map((e) => e.high).reduce((a, b) => a > b ? a : b).toStringAsFixed(2)}',
                color: Colors.green,
                icon: Icons.arrow_upward,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget to build the line chart
  Widget _buildLineChart() {
    final spots =
        widget.chartData.asMap().entries.map((entry) {
          return FlSpot(entry.key.toDouble(), entry.value.close);
        }).toList();

    final minY = widget.chartData
        .map((e) => e.low)
        .reduce((a, b) => a < b ? a : b);
    final maxY = widget.chartData
        .map((e) => e.high)
        .reduce((a, b) => a > b ? a : b);
    final padding = (maxY - minY) * 0.1;

    return LineChart(
      LineChartData(
        // FlGridData to show grid lines horizontally
        gridData: const FlGridData(show: true, drawVerticalLine: false),
        titlesData: FlTitlesData(
          // Configure y-axis labels
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 50,
              getTitlesWidget: (value, meta) {
                // Format y-axis labels as currency
                return Text(
                  '\$${value.toStringAsFixed(0)}',
                  style: TextStyle(color: AppColors.textHeading, fontSize: 10),
                );
              },
            ),
          ),
          // Configure x-axis labels
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                // Format x-axis labels as date
                if (index >= 0 && index < widget.chartData.length) {
                  final date = widget.chartData[index].date;
                  return Text(
                    '${date.day}/${date.month}',
                    style: TextStyle(
                      color: AppColors.textHeading,
                      fontSize: 10,
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          // Hide top and right axis labels
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          // Hide right axis labels
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),
        // Set x and y axis ranges
        minX: 0,
        maxX: (widget.chartData.length - 1).toDouble(),
        minY: minY - padding,
        maxY: maxY + padding,
        // Configure line chart data
        lineBarsData: [
          LineChartBarData(
            // Configure line chart spots
            spots: spots,
            isCurved: true,
            gradient: LinearGradient(
              colors: [AppColors.primaryGreen400, AppColors.primaryGreen300],
            ),
            barWidth: 3,
            isStrokeCapRound: true,
            // Draw a small dot at each spot
            dotData: const FlDotData(show: true),
            // Fill the area below the line
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryGreen400.withValues(alpha: 0.3),
                  AppColors.primaryGreen400.withValues(alpha: 0.1),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
        // Configure line touch data
        lineTouchData: LineTouchData(
          enabled: true,
          touchTooltipData: LineTouchTooltipData(
            // Editing the tooltip (pop up thing once you tap on a spot)
            getTooltipColor:
                (touchedSpot) =>
                    AppColors.primaryGreen400.withValues(alpha: 0.9),
            tooltipBorder: BorderSide.none,
            tooltipPadding: const EdgeInsets.all(8),
            tooltipMargin: 8,
            getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
              return touchedBarSpots
                  .map((barSpot) {
                    final index = barSpot.x.toInt();
                    if (index >= 0 && index < widget.chartData.length) {
                      final data = widget.chartData[index];
                      return LineTooltipItem(
                        '${data.date.day}/${data.date.month}\n\$${data.close.toStringAsFixed(2)}',
                        const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      );
                    }
                    return null;
                  })
                  .whereType<LineTooltipItem>()
                  .toList();
            },
          ),
        ),
      ),
    );
  }

  // Widget to build the candlestick chart
  Widget _buildCandlestickChart() {
    // Find the minimum and maximum values for the y-axis with enough padding
    final minY = widget.chartData
        .map((e) => e.low)
        .reduce((a, b) => a < b ? a : b);
    final maxY = widget.chartData
        .map((e) => e.high)
        .reduce((a, b) => a > b ? a : b);
    final padding = (maxY - minY) * 0.1;

    return BarChart(
      BarChartData(
        // Bar chart max and min values with padding
        alignment: BarChartAlignment.spaceAround,
        maxY: maxY + padding,
        minY: minY - padding,
        // Bar chart titles
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 50,
              getTitlesWidget: (value, meta) {
                // Format y-axis labels as currency
                return Text(
                  '\$${value.toStringAsFixed(0)}',
                  style: TextStyle(color: AppColors.textHeading, fontSize: 10),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                // Format x-axis labels as date
                final index = value.toInt();
                if (index >= 0 && index < widget.chartData.length) {
                  final date = widget.chartData[index].date;
                  return Text(
                    '${date.day}/${date.month}',
                    style: TextStyle(
                      color: AppColors.textHeading,
                      fontSize: 10,
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        // Bar chart border
        borderData: FlBorderData(show: false),
        // Bar chart grid
        gridData: const FlGridData(show: true, drawVerticalLine: false),
        // Iterate through the chart data and create a bar group for each data point
        barGroups:
            widget.chartData.asMap().entries.map((entry) {
              final index = entry.key;
              final data = entry.value;
              final isPositive = data.close >= data.open;
              final bodyHeight = (data.close - data.open).abs();
              final bodyY = isPositive ? data.open : data.close;

              return BarChartGroupData(
                x: index,
                barRods: [
                  // High-Low line (thin bar)
                  BarChartRodData(
                    toY: data.high,
                    fromY: data.low,
                    color: Colors.grey.withValues(alpha: 0.6),
                    width: 1,
                  ),
                  // Open-Close body (thick bar)
                  BarChartRodData(
                    toY: bodyY + bodyHeight,
                    fromY: bodyY,
                    color: isPositive ? Colors.green : Colors.red,
                    width: 8,
                  ),
                ],
              );
            }).toList(),
        // Bar chart touch data
        barTouchData: BarTouchData(
          enabled: true,
          // Bar chart touch tooltip data
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (group) => Colors.black87,
            tooltipBorder: BorderSide.none,
            tooltipPadding: const EdgeInsets.all(8),
            tooltipMargin: 8,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              if (groupIndex >= 0 && groupIndex < widget.chartData.length) {
                final data = widget.chartData[groupIndex];
                return BarTooltipItem(
                  '${data.date.day}/${data.date.month}\n'
                  'Open: \$${data.open.toStringAsFixed(2)}\n'
                  'High: \$${data.high.toStringAsFixed(2)}\n'
                  'Low: \$${data.low.toStringAsFixed(2)}\n'
                  'Close: \$${data.close.toStringAsFixed(2)}',
                  const TextStyle(color: Colors.white, fontSize: 11),
                );
              }
              return null;
            },
          ),
        ),
      ),
    );
  }

  // Widget to display the statistics of the stock
  Widget _buildStatistics() {
    // Lowest price in the week
    final weekLow = widget.chartData
        .map((e) => e.low)
        .reduce((a, b) => a < b ? a : b);
    // Highest price in the week
    final weekHigh = widget.chartData
        .map((e) => e.high)
        .reduce((a, b) => a > b ? a : b);
    // Average volume in the week
    final avgVolume =
        widget.chartData.map((e) => e.volume).reduce((a, b) => a + b) /
        widget.chartData.length;
    // First price in the week
    final firstPrice = widget.chartData.first.close;
    // Last price in the week
    final lastPrice = widget.chartData.last.close;
    // Week change percentage
    final weekChange = ((lastPrice - firstPrice) / firstPrice) * 100;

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
              Icon(Icons.analytics, color: AppColors.primaryGreen400, size: 20),
              const SizedBox(width: 8),
              Text(
                'Weekly Statistics',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textHeading,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: StatCard(
                  // Week change percentage
                  title: 'Week Change',
                  value:
                      '${weekChange >= 0 ? '+' : ''}${weekChange.toStringAsFixed(2)}%',
                  color: weekChange >= 0 ? Colors.green : Colors.red,
                  icon:
                      weekChange >= 0 ? Icons.trending_up : Icons.trending_down,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  // Average volume in the week
                  title: 'Avg Volume',
                  value: '${(avgVolume / 1000000).toStringAsFixed(1)}M',
                  color: AppColors.primaryGreen400,
                  icon: Icons.bar_chart,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: StatCard(
                  // Week range
                  title: 'Week Range',
                  value: '\$${(weekHigh - weekLow).toStringAsFixed(2)}',
                  color: Colors.blue,
                  icon: Icons.height,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  // Volatility
                  title: 'Volatility',
                  value:
                      '${((weekHigh - weekLow) / weekLow * 100).toStringAsFixed(1)}%',
                  color: Colors.deepOrange,
                  icon: Icons.show_chart,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget to display the historical data table of the stock
  Widget _buildDataTable() {
    return Container(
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
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.table_chart,
                  color: AppColors.primaryGreen400,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Historical Data',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textHeading,
                  ),
                ),
              ],
            ),
          ),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(
                AppColors.primaryGreen50,
              ),
              // Data table row height
              dataRowMinHeight: 48,
              columns: const [
                DataColumn(
                  label: Text(
                    'Date',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Open',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'High',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Low',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Close',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Volume',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Change',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
              rows:
                  widget.chartData.asMap().entries.map((entry) {
                    final data = entry.value;
                    final change = data.close - data.open;
                    final changePercent = (change / data.open) * 100;

                    return DataRow(
                      cells: [
                        DataCell(
                          Text(
                            '${data.date.day}/${data.date.month}',
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                        DataCell(Text('\$${data.open.toStringAsFixed(2)}')),
                        DataCell(
                          Text(
                            '\$${data.high.toStringAsFixed(2)}',
                            style: const TextStyle(color: Colors.green),
                          ),
                        ),
                        DataCell(
                          Text(
                            '\$${data.low.toStringAsFixed(2)}',
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                        DataCell(
                          Text(
                            '\$${data.close.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                        DataCell(
                          Text(
                            '${(data.volume / 1000000).toStringAsFixed(1)}M',
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  change >= 0
                                      ? AppColors.primaryGreen50
                                      : AppColors.accentPurple100,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${change >= 0 ? '+' : ''}${changePercent.toStringAsFixed(1)}%',
                              style: TextStyle(
                                color: change >= 0 ? Colors.green : Colors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
