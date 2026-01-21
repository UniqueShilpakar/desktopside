import 'package:desktopside/src/controllers/dashboard_controller/charts_controller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class AgentPerformanceChart extends StatelessWidget {
  final ChartsController controller;

  const AgentPerformanceChart({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF6EB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Agent Performance',
            style: TextStyle(
              fontStyle: FontStyle.italic,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: _calculateMaxY(),
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (group) => Colors.blueGrey.shade800,
                    tooltipPadding: const EdgeInsets.all(8),
                    tooltipMargin: 8,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final agent = controller.agentsData[group.x.toInt()];
                      final label = rodIndex == 0 ? 'Bookings' : 'Revenue';
                      final value = rod.toY.toInt();
                      return BarTooltipItem(
                        '${agent.name}\n$label: $value',
                        const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        if (value.toInt() >= 0 && 
                            value.toInt() < controller.agentsData.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              controller.agentsData[value.toInt()].name,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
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
                      reservedSize: 40,
                      interval: _calculateInterval(),
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        );
                      },
                    ),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: _calculateInterval(),
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.grey.shade200,
                      strokeWidth: 1,
                    );
                  },
                ),
                borderData: FlBorderData(show: false),
                barGroups: _buildBarGroups(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              _LegendItem(
                color: Color(0xFF113C7C),
                label: 'Bookings',
              ),
              SizedBox(width: 20),
              _LegendItem(
                color: Color(0xFFF7A032),
                label: 'Revenue',
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Calculate max Y value dynamically based on data
  double _calculateMaxY() {
    double maxValue = 0;
    for (var agent in controller.agentsData) {
      if (agent.bookings > maxValue) maxValue = agent.bookings.toDouble();
      if (agent.revenue > maxValue) maxValue = agent.revenue.toDouble();
    }
    // Add 20% padding to max value
    return (maxValue * 1.2).ceilToDouble();
  }

  // Calculate interval dynamically
  double _calculateInterval() {
    final maxY = _calculateMaxY();
    if (maxY <= 100) return 20;
    if (maxY <= 200) return 40;
    if (maxY <= 300) return 50;
    if (maxY <= 500) return 100;
    return 150;
  }

  List<BarChartGroupData> _buildBarGroups() {
    return controller.agentsData.asMap().entries.map((entry) {
      final index = entry.key;
      final data = entry.value;
      
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: data.bookings.toDouble(),
            color: const Color(0xFF113C7C),
            width: 40,
            borderRadius: BorderRadius.circular(4),
          ),
          BarChartRodData(
            toY: data.revenue.toDouble(),
            color: const Color(0xFFF7A032),
            width: 40,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      );
    }).toList();
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}