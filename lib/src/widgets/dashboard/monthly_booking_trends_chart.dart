import 'package:desktopside/src/controllers/dashboard_controller/BookingTrendsController.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MonthlyBookingTrendsChart extends StatelessWidget {
  const MonthlyBookingTrendsChart({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Bookingtrendscontroller());
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color:  Color(0xFFFEF6EB), 
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and view buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isMobile ? 'Trip Analysis' : 'Monthly Booking Trends',
                style: TextStyle(
                  fontSize: isMobile ? 16 : 18,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  color: isMobile ? const Color(0xFF1F2937) : const Color(0xFF1F2937),
                ),
              ),
              Obx(
                () => Row(
                  children: [
                    _ViewButton(
                      label: 'Daily',
                      isSelected: controller.selectedView.value == 'Daily',
                      onTap: () => controller.changeView('Daily'),
                      isMobile: isMobile,
                    ),
                    const SizedBox(width: 8),
                    _ViewButton(
                      label: 'Monthly',
                      isSelected: controller.selectedView.value == 'Monthly',
                      onTap: () => controller.changeView('Monthly'),
                      isMobile: isMobile,
                    ),
                    const SizedBox(width: 8),
                    _ViewButton(
                      label: 'Yearly',
                      isSelected: controller.selectedView.value == 'Yearly',
                      onTap: () => controller.changeView('Yearly'),
                      isMobile: isMobile,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Chart
          SizedBox(
            height: isMobile ? 200 : 250,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: !isMobile,
                  horizontalInterval: 100,
                  verticalInterval: 1,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.grey.shade300,
                      strokeWidth: 1,
                      dashArray: isMobile ? [5, 5] : null,
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(color: Colors.grey.shade200, strokeWidth: 1);
                  },
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 1,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        if (value.toInt() >= 0 &&
                            value.toInt() < controller.months.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              controller.months[value.toInt()],
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: isMobile ? 10 : 12,
                              ),
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 100,
                      reservedSize: isMobile ? 35 : 42,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: isMobile ? 10 : 12,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 11,
                minY: 0,
                maxY: 600,
                lineBarsData: [
                  // Revenue/Trip Expenditure line (orange area)
                  LineChartBarData(
                    spots: List.generate(
                      controller.revenueData.length,
                      (index) => FlSpot(
                        index.toDouble(),
                        controller.revenueData[index],
                      ),
                    ),
                    isCurved: true,
                    color: const Color(0xFFD9A574),
                    barWidth: isMobile ? 3 : 2,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: isMobile ? 4 : 3,
                          color: const Color(0xFFD9A574),
                          strokeWidth: 2,
                          strokeColor: Colors.white,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: !isMobile, 
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFFF7A032).withValues(alpha: 0.6),
                          const Color(0xFFF5E5D3).withValues(alpha: 0.3),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  // Bookings/Trip Bookings line (blue area)
                  LineChartBarData(
                    spots: List.generate(
                      controller.bookingsData.length,
                      (index) => FlSpot(
                        index.toDouble(),
                        controller.bookingsData[index],
                      ),
                    ),
                    isCurved: true,
                    color: const Color(0xFF7D9EB5),
                    barWidth: isMobile ? 3 : 2,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: isMobile ? 4 : 3,
                          color: const Color(0xFF7D9EB5),
                          strokeWidth: 2,
                          strokeColor: Colors.white,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: !isMobile, 
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF113C7C).withValues(alpha: 0.6),
                          const Color(0xFF8CADC4).withValues(alpha: 0.3),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  enabled: true,
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (touchedSpot) =>
                        Colors.blueGrey.shade800,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _LegendItem(
                color: const Color(0xFF113C7C),
                label: isMobile ? 'Trip Bookings' : 'Bookings',
                isMobile: isMobile,
              ),
              const SizedBox(width: 24),
              _LegendItem(
                color: const Color(0xFFF7A032),
                label: isMobile ? 'Trip Expenditure' : 'Revenue',
                isMobile: isMobile,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// View button widget
class _ViewButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isMobile;

  const _ViewButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 12 : 20,
          vertical: isMobile ? 6 : 10,
        ),
        decoration: BoxDecoration(
          color: isSelected 
              ? (isMobile ? const Color(0xFF1E3A8A) : const Color(0xFFB8D4E8))
              : Colors.white,
          borderRadius: BorderRadius.circular(isMobile ? 6 : 7),
          border: Border.all(
            color: isSelected 
                ? (isMobile ? const Color(0xFF1E3A8A) : const Color(0xFF7D9EB5))
                : Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: isMobile ? 11 : 14,
            color: isSelected 
                ? (isMobile ? Colors.white : const Color(0xFF2C3E50))
                : Colors.grey.shade700,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

// Legend item widget
class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final bool isMobile;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: isMobile ? 10 : 12,
          height: isMobile ? 10 : 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: isMobile ? 11 : 13,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }
}