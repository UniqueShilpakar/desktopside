import 'package:flutter/material.dart';

class TimeFilterButtons extends StatelessWidget {
  final String selectedFilter;
  final Function(String) onFilterChanged;

  const TimeFilterButtons({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final filters = ['Daily', 'Monthly', 'Yearly'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: filters.map((filter) {
        final isSelected = selectedFilter == filter;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: OutlinedButton(
            onPressed: () => onFilterChanged(filter),
            style: OutlinedButton.styleFrom(
              backgroundColor: isSelected ? Colors.white : const Color(0xFFF5F5F5),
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
  }
}