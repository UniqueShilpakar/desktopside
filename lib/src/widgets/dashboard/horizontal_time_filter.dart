import 'package:desktopside/src/controllers/dashboard_controller/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HorizontalTimeFilter extends StatelessWidget {
  final DashboardController controller;
  const HorizontalTimeFilter({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final filters = ['Daily', 'Monthly', 'Yearly'];
    
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: filters.map((filter) {
          final isSelected = controller.selectedTimeFilter.value == filter;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: OutlinedButton(
              onPressed: () => controller.changeTimeFilter(filter),
              style: OutlinedButton.styleFrom(
                backgroundColor: isSelected
                    ? Colors.white
                    : const Color(0xFFF5F5F5),
                side: BorderSide(
                  color: isSelected ? const Color(0xFF1E5BA8) : Colors.grey[300]!,
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: Text(
                filter,
                style: TextStyle(
                  color: isSelected ? const Color(0xFF1E5BA8) : Colors.black87,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          );
        }).toList(),
      );
    });
  }
}