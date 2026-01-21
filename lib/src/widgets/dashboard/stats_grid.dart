import 'package:desktopside/src/controllers/dashboard_controller/dashboard_controller.dart';
import 'package:desktopside/src/widgets/dashboard/stat_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StatsGrid extends StatelessWidget {
  final DashboardController controller;

  const StatsGrid({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final statsList = controller.stats;
      
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        childAspectRatio: 1.2, 
        crossAxisSpacing: 12,
        mainAxisSpacing: 12, 
        children: statsList
            .map((cardModel) => StatCard(model: cardModel))
            .toList(),
      );
    });
  }
}