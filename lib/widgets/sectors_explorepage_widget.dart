import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart';
import 'dart:math';

// Widget to display a list of sectors with their names, icons, and change percentages
class SectorsExplorePageWidget extends StatelessWidget {
  // Random number generator for the change percentages
  final Random _random = Random();

  SectorsExplorePageWidget({super.key});

  List<Map<String, dynamic>> get sectors => [
    {
      'name': 'Technology',
      'color': AppColors.background50,
      'icon': Icons.computer_rounded,
      'changePercentage': _random.nextDouble() * 10,
    },
    {
      'name': 'Real Estate',
      'color': AppColors.background50,
      'icon': Icons.home_work_rounded,
      'changePercentage': _random.nextDouble() * 10,
    },
    {
      'name': 'Telecom\nServices',
      'color': AppColors.background50,
      'icon': Icons.phone_in_talk_rounded,
      'changePercentage': _random.nextDouble() * 10,
    },
    {
      'name': 'Financial\nServices',
      'color': AppColors.background50,
      'icon': Icons.attach_money_rounded,
      'changePercentage': _random.nextDouble() * 10,
    },
    {
      'name': 'Healthcare',
      'color': AppColors.background50,
      'icon': Icons.health_and_safety_rounded,
      'changePercentage': _random.nextDouble() * 10,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        // Enabling horizontal scrolling
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children:
                // Mapping each sector to a card widget
                sectors.map((sector) {
                  // Calculating the width of the card based on the screen size
                  final double cardWidth =
                      // 40% of the screen width
                      MediaQuery.of(context).size.width * 0.4;
                  return Container(
                    width: cardWidth,
                    // Adding horizontal margin between cards
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: Card(
                      color: sector['color'],
                      // Adding padding inside the card
                      child: Padding(
                        padding: const EdgeInsets.all(7),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Icon(
                                sector['icon'],
                                color: AppColors.textTitle,
                              ),
                              title: Text(
                                sector['name'],
                                // Limiting the number of lines to 1
                                maxLines: 1,
                                // In case the text is too long, it will be ellipsized
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.textTitle,
                                  fontSize: 14,
                                ),
                              ),
                              onTap: () {},
                            ),
                            // If the change percentage is not null, show it
                            if (sector['changePercentage'] != null)
                              Padding(
                                padding: const EdgeInsets.only(left: 16.0),
                                child: Text(
                                  '+${sector['changePercentage'].toStringAsFixed(2)}%',
                                  style: const TextStyle(
                                    color: AppColors.primaryGreen400,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),
        ),
      ),
    );
  }
}
