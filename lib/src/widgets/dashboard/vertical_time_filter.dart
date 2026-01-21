
import 'package:flutter/material.dart';
import '../../controllers/dashboard_controller/dashboard_controller.dart';

class VerticalTimeFilter extends StatelessWidget {
  final DashboardController controller;

  const VerticalTimeFilter({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final filters = ['Daily', 'Monthly', 'Yearly'];

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: filters.map((filter) {
          final isSelected = controller.selectedTimeFilter.value == filter;
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: InkWell(
              onTap: () => controller.changeTimeFilter(filter),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 90,
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFE3F2FD) : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF1E5BA8)
                        : Colors.grey[300]!,
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    filter,
                    style: TextStyle(
                      color:
                          isSelected ? const Color(0xFF1E5BA8) : Colors.black87,
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}