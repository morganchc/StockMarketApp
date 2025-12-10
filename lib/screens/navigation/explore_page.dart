import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart';
import 'package:stockmarket/widgets/assets_widget.dart';
import 'package:stockmarket/widgets/moving_stocks_widget.dart';
import 'package:stockmarket/widgets/sectors_explorepage_widget.dart';
import 'package:stockmarket/widgets/trending_stocks_widget.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen400,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textTitle),
        // Removes the back button
        automaticallyImplyLeading: false,

        centerTitle: true,
        title: const Text(
          'Explore Page',
          style: TextStyle(
            color: AppColors.accentPurple50,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      backgroundColor: AppColors.background100,

      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 14),
              // Search field
              SizedBox(
                width: 360,
                height: 35,
                child: TextField(
                  decoration: InputDecoration(
                    // Search icon
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xff9EA8A8),
                    ),
                    // Hint text
                    contentPadding: EdgeInsets.symmetric(vertical: 5),
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Color(0xff859292)),
                    // Border
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide(color: Color(0xFF859292)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide(color: Color(0xff014B3F)),
                    ),
                  ),
                ),
              ),
              // Sectors widget
              const SizedBox(height: 8),
              SectorsExplorePageWidget(),
              const SizedBox(height: 2),
              Text(
                'Stocks',
                style: TextStyle(
                  color: AppColors.textTitle,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Trending stocks widget
              TrendingStocksWidget(),
              const SizedBox(height: 2),
              // Moving stocks widget
              MovingStocksWidget(),
              const SizedBox(height: 20),
              Text(
                'Assets',
                style: TextStyle(
                  color: AppColors.textTitle,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 18),
              // Currencies widget
              CurrenciesWidget(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
