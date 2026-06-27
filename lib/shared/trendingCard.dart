import 'package:flutter/material.dart';
import 'package:novaflix/models/trending_now.dart';

class Trendingcard extends StatelessWidget {
  final TrendingNow trend;

  const Trendingcard({super.key, required this.trend});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(10),
      child: Container(
        height: 100,
        width: 100,
        padding: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: trend.color,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(trend.name),
            Text(trend.owner)
          ],
        ),
      ),
    );
  }
}