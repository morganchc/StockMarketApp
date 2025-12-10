import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:stockmarket/widgets/holdings_widget.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Title of Screen
      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen400,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textTitle),
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          'Detailed Portfolio',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      backgroundColor: AppColors.background100,
      body: SafeArea(
        // Making everything in screen scrollable
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Portfolio Values Box
                    Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(16),
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PORTFOLIO VALUE',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              color: AppColors.textSubtitle,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            ' \$ 1,580.00',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Portfolio Gains Box
                    Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(16),
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PORTFOLIO GAINS',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              color: AppColors.textSubtitle,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '+\$ 1,580.00',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryGreen200,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Portfolio Overview
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Portfolio Overview',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textTitle,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),

                // Scrollable charts horizontally
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // Chart 1: In the last week
                      Container(
                        margin: const EdgeInsets.only(left: 0, right: 8),
                        child: Image.asset(
                          'assets/images/performance - last week.png',
                          width: 430,
                          height: 390,
                          fit: BoxFit.contain,
                        ),
                      ),

                      // Chart 2: In the last 6 months
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: Image.asset(
                          'assets/images/performance - 6 months.png',
                          width: 430,
                          height: 390,
                          fit: BoxFit.contain,
                        ),
                      ),

                      // Chart 3: In the last 3 years
                      Container(
                        margin: const EdgeInsets.only(left: 8, right: 16),
                        child: Image.asset(
                          'assets/images/performance - 3 years.png',
                          width: 430,
                          height: 390,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 1),

                // Investment Goal Box
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  // Centering text for Investment Goal
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        'Investment Goal',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          SizedBox(
                            width: 100,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 90,
                                    height: 90,
                                    child: CircularProgressIndicator(
                                      value: 0.65,
                                      backgroundColor: Color(0xffFFEDA3),
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Color(0xffCC3399),
                                      ),
                                      strokeWidth: 10,
                                    ),
                                  ),
                                  const Text(
                                    '62.5%',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: const TextSpan(
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                ),
                                children: [
                                  TextSpan(text: 'You have reached '),
                                  TextSpan(
                                    text: '62.5%',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(text: '\nof your investment goal.'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                // Sectors Box
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        textAlign: TextAlign.center,
                        'Sectors',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Chart and Text for Asset Allocation
                          SizedBox(
                            width: 100,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  textAlign: TextAlign.center,
                                  'Asset Allocation',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 30),
                                SizedBox(
                                  width: 100,
                                  height: 100,
                                  child: PieChart(
                                    PieChartData(
                                      sectionsSpace: 0,
                                      centerSpaceRadius: 25,
                                      sections: [
                                        PieChartSectionData(
                                          color: AppColors.primaryGreen500,
                                          value: 40,
                                          title: '',
                                          radius: 25,
                                          titleStyle: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          color: AppColors.primaryGreen400,
                                          value: 25,
                                          title: '',
                                          radius: 25,
                                          titleStyle: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          color: AppColors.primaryGreen300,
                                          value: 20,
                                          title: '',
                                          radius: 25,
                                          titleStyle: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          color: AppColors.primaryGreen100,
                                          value: 15,
                                          title: '',
                                          radius: 25,
                                          titleStyle: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 30),
                              // Text on the right side (legend of pie chart)
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  _legendItem(
                                    AppColors.primaryGreen500,
                                    'Communications',
                                    '40%',
                                  ),
                                  _legendItem(
                                    AppColors.primaryGreen400,
                                    'Technology',
                                    '25%',
                                  ),
                                  _legendItem(
                                    AppColors.primaryGreen300,
                                    'Healthcare',
                                    '20%',
                                  ),
                                  _legendItem(
                                    AppColors.primaryGreen100,
                                    'Financial Services',
                                    '15%',
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 50),

                      // Diversification section
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Diversification',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  'Score:',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(width: 8),

                                // Button-like interface for 'Moderate'
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFE8A3),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'Moderate',
                                    style: TextStyle(
                                      color: Color(0xFFE48704),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 22),

                            // Progress bar to measure diversification
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: 0.7,
                                minHeight: 8,
                                backgroundColor: Color(0xFFE7E9E3),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFFFFE8A3),
                                ),
                              ),
                            ),
                            // Final text in Sectors box
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: const TextSpan(
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: '70% ',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          '\n of your portfolio is in the Technology Sector. ',
                                    ),
                                    TextSpan(
                                      text:
                                          '\n Consider diversifying to other sectors to ',
                                    ),
                                    TextSpan(
                                      text:
                                          '\n increase your earning potential. ',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Your Holdings Section
                const SizedBox(height: 12),
                const YourHoldings(),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget to build the legend for the pie chart
  Widget _legendItem(Color color, String label, String percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          // Colored circle
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),

          // Label
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, color: Colors.black),
            ),
          ),

          // Percentage
          Text(
            percentage,
            style: const TextStyle(fontSize: 14, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
