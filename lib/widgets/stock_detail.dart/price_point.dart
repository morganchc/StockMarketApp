import 'package:flutter/material.dart';
import '../../colors/colors_app.dart';

// Class to display the price point of the stock
class PricePoint extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const PricePoint({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: AppColors.textHeading.withValues(alpha: 0.7),
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
