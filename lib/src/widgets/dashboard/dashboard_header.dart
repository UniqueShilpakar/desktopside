import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  final bool isMobile;

  DashboardHeader({super.key, required this.isMobile}); 

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return SizedBox.shrink(); 
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
      decoration: BoxDecoration(
        gradient: LinearGradient( 
          colors: [Color(0xFF113C7C), Color(0xFF2C6AB8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [ 
                Text(
                  'Dashboard Overview',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Sunday, November, 22, 2025 | Real-time insights into your travel management system',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(24),
            ),
            child: IconButton(
              icon: Icon(Icons.chevron_left, color: Colors.white, size: 28), 
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}