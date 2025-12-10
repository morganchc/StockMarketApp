import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart' show AppColors;
import 'package:stockmarket/models/currencies_data.dart';
import 'package:stockmarket/services/alphavantage_service2.dart';

// Widget to display the currencies in the assets section
class CurrenciesWidget extends StatefulWidget {
  const CurrenciesWidget({super.key});

  @override
  State<CurrenciesWidget> createState() => _CurrenciesWidgetState();
}

class _CurrenciesWidgetState extends State<CurrenciesWidget> {
  final AlphaVantageService service = AlphaVantageService();
  // Future to fetch the currency data
  late Future<List<CurrencyData>> _futureCurrencies;

  @override
  void initState() {
    super.initState();
    // Helper method from alphavantage_service2.dart
    _futureCurrencies = service.fetchCurrencyData();
  }

  @override
  Widget build(BuildContext context) {
    // FutureBuilder to display the currency data
    return FutureBuilder<List<CurrencyData>>(
      future: _futureCurrencies,
      builder: (context, snapshot) {
        // Loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          // Error state
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          // No data state
          return const Center(child: Text('Failed to load currencies'));
        }

        final currencies = snapshot.data!;

        // Table to display the currency data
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
            // Data table rows
            rows:
                currencies.take(6).map((currency) {
                  // Helper method to determine if the change is up or down
                  final isUp =
                      !currency.changePercent.toString().startsWith('-');
                  return DataRow(
                    cells: [
                      DataCell(
                        Text(
                          currency.symbol,
                          style: TextStyle(
                            color: AppColors.textTitle,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      DataCell(Text(currency.price.toStringAsFixed(4))),
                      DataCell(
                        Text(
                          '${currency.changePercent.toStringAsFixed(2)}%',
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
        );
      },
    );
  }
}
