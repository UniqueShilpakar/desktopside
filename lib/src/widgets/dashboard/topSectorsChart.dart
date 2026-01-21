import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';
import 'dart:math' as math;
import '../../controllers/dashboard_controller/leadsController.dart';

class Topsectorschart extends StatelessWidget {
  final LeadsController controller;
  
  Topsectorschart({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1024;
        
        final containerWidth = constraints.maxWidth;
        final chartHeight = isMobile ? 240.0 : (isTablet ? 300.0 : 320.0);
        final pieRadius = isMobile ? 55.0 : (isTablet ? 100.0 : 125.0);
        final fontSize = isMobile ? 8.0 : (isTablet ? 9.5 : 10.0);
        final percentageSize = isMobile ? 7.5 : (isTablet ? 8.5 : 9.0);
        
        return Container(
          width: containerWidth,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF6EB), 
            borderRadius: BorderRadius.circular(16),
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Top 10 Sectors',
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1F2937),
                    ),
                  ),
                 
                ],
              ),
              SizedBox(height: isMobile ? 16 : 20),
              Obx(() {
                if (controller.topSectorsData.isEmpty) {
                  return SizedBox(
                    height: chartHeight,
                    child: const Center(
                      child: Text('No data available'),
                    ),
                  );
                }
                
                return SizedBox(
                  height: chartHeight,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Pie Chart centered
                      Center(
                        child: SizedBox(
                          width: pieRadius * 2,
                          height: pieRadius * 2,
                          child: PieChart(
                            PieChartData(
                              sectionsSpace: 0,
                              centerSpaceRadius: 0,
                              startDegreeOffset: -90,
                              sections: controller.topSectorsData.map((sector) {
                                return PieChartSectionData(
                                  value: sector.percentage,
                                  title: '',
                                  color: sector.color,
                                  radius: pieRadius,
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                      // Custom painter for lines and labels
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _SectorLabelPainter(
                            sectors: controller.topSectorsData,
                            isMobile: isMobile,
                            isTablet: isTablet,
                            pieRadius: pieRadius,
                            fontSize: fontSize,
                            percentageSize: percentageSize,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

class _SectorLabelPainter extends CustomPainter {
  final List<dynamic> sectors;
  final bool isMobile;
  final bool isTablet;
  final double pieRadius;
  final double fontSize;
  final double percentageSize;

  _SectorLabelPainter({
    required this.sectors,
    required this.isMobile,
    required this.isTablet,
    required this.pieRadius,
    required this.fontSize,
    required this.percentageSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    List<_LabelConfig> labelConfigs;
    
    if (isMobile) {
      labelConfigs = [
        _LabelConfig(-30.0, 0.75, 0.05, TextAlign.left, 14.0),
        _LabelConfig(-15.0, 0.85, 0.38, TextAlign.left, 14.0),
        _LabelConfig(5.0, 0.75, 0.65, TextAlign.left, 14.0),
        _LabelConfig(25.0, 0.10, 0.80, TextAlign.left, 14.0),
        _LabelConfig(180.0, 0.10, 0.70, TextAlign.center, 8.0),
        _LabelConfig(155.0, 0.10, 0.50, TextAlign.right, 14.0),
        _LabelConfig(175.0, 0.15, 0.40, TextAlign.right, 14.0),
        _LabelConfig(200.0, 0.20, 0.30, TextAlign.right, 14.0),
        _LabelConfig(210.0, 0.25, 0.20, TextAlign.right, 14.0),
        _LabelConfig(310.0, 0.30, 0.01, TextAlign.right, 14.0),
      ];
    } else if (isTablet) {
      labelConfigs = [
        _LabelConfig(-30.0, 0.90, 0.05, TextAlign.left, 25.0),
        _LabelConfig(-20.0, 0.90, 0.36, TextAlign.left, 32.0),
        _LabelConfig(20.0, 0.90, 0.75, TextAlign.left, 32.0),
        _LabelConfig(140.0, 0.80, 0.90, TextAlign.center, 22.0),
        _LabelConfig(140.0, 0.10, 0.99, TextAlign.right, 32.0),
        _LabelConfig(155.0, 0.10, 0.75, TextAlign.right, 32.0),
        _LabelConfig(170.0, 0.10, 0.50, TextAlign.right, 32.0),
        _LabelConfig(185.0, 0.10, 0.35, TextAlign.right, 32.0),
        _LabelConfig(200.0, 0.10, 0.18, TextAlign.right, 32.0),
        _LabelConfig(215.0, 0.10, 0.01, TextAlign.right, 32.0),
      ];
    } else {
      labelConfigs = [
        _LabelConfig(-30.0, 0.70, 0.110, TextAlign.left, 38.0),
        _LabelConfig(-20.0, 0.92, 0.36, TextAlign.left, 38.0),
        _LabelConfig(20.0, 0.92, 0.80, TextAlign.left, 38.0),
        _LabelConfig(140.0, 0.12, 0.95, TextAlign.center, 25.0),
        _LabelConfig(140.0, 0.08, 0.80, TextAlign.right, 38.0),
        _LabelConfig(155.0, 0.08, 0.60, TextAlign.right, 38.0),
        _LabelConfig(170.0, 0.08, 0.40, TextAlign.right, 38.0),
        _LabelConfig(185.0, 0.08, 0.25, TextAlign.right, 38.0),
        _LabelConfig(200.0, 0.08, 0.15, TextAlign.right, 38.0),
        _LabelConfig(215.0, 0.08, 0.05, TextAlign.right, 38.0),
      ];
    }

    double currentAngle = -90.0;

    for (int i = 0; i < sectors.length && i < labelConfigs.length; i++) {
      final sector = sectors[i];
      final config = labelConfigs[i];
      
      final sectorAngle = (sector.percentage / 100) * 360;
      final midAngle = currentAngle + (sectorAngle / 2);
      final radians = midAngle * (math.pi / 180);

      final edgeX = center.dx + pieRadius * math.cos(radians);
      final edgeY = center.dy + pieRadius * math.sin(radians);

      final labelX = size.width * config.labelX;
      final labelY = size.height * config.labelY;
      
      final linePaint = Paint()
        ..color = sector.color.withValues()
        ..strokeWidth = isMobile ? 0.6 : 1.0
        ..style = PaintingStyle.stroke;

      final linePath = Path();
      linePath.moveTo(edgeX, edgeY);
      
      if (config.alignment == TextAlign.left) {
        final elbowX = labelX - config.horizontalLength;
        linePath.lineTo(elbowX, labelY);
        linePath.lineTo(labelX, labelY);
      } else if (config.alignment == TextAlign.right) {
        final elbowX = labelX + config.horizontalLength;
        linePath.lineTo(elbowX, labelY);
        linePath.lineTo(labelX, labelY);
      } else {
        final elbowY = labelY - 8;
        linePath.lineTo(labelX, elbowY);
        linePath.lineTo(labelX, labelY);
      }

      canvas.drawPath(linePath, linePaint);

      final textPainter = TextPainter(
        textDirection: TextDirection.ltr,
      );

      // Route text
      textPainter.text = TextSpan(
        text: sector.route,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF374151),
        ),
      );
      textPainter.layout();
      
      double textX = labelX;
      if (config.alignment == TextAlign.right) {
        textX -= textPainter.width;
      } else if (config.alignment == TextAlign.center) {
        textX -= textPainter.width / 2;
      }
      
      textPainter.paint(canvas, Offset(textX, labelY - (isMobile ? 8 : 12)));

      // Percentage text
      textPainter.text = TextSpan(
        text: '${sector.percentage.toStringAsFixed(2)}%',
        style: TextStyle(
          fontSize: percentageSize,
          fontWeight: FontWeight.w400,
          color: const Color(0xFF9CA3AF),
        ),
      );
      textPainter.layout();
      
      textX = labelX;
      if (config.alignment == TextAlign.right) {
        textX -= textPainter.width;
      } else if (config.alignment == TextAlign.center) {
        textX -= textPainter.width / 2;
      }
      
      textPainter.paint(canvas, Offset(textX, labelY));

      currentAngle += sectorAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _LabelConfig {
  final double angle;
  final double labelX;
  final double labelY;
  final TextAlign alignment;
  final double horizontalLength;

  _LabelConfig(this.angle, this.labelX, this.labelY, this.alignment, this.horizontalLength);
}