import 'package:flutter/material.dart';
import '../../controllers/dashboard_controller/charts_controller.dart';
import 'dart:math' as math;

class TopAirlinesChart extends StatelessWidget {
  final ChartsController controller;

  TopAirlinesChart({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine device type based on width
        final isMobile = constraints.maxWidth < 600;
        final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1024;
        
        // Responsive sizes
        final padding = isMobile ? 16.0 : 20.0;
        final titleSize = isMobile ? 16.0 : 18.0;
        final topSpacing = isMobile ? 16.0 : 20.0;
        final chartHeight = isMobile ? 280.0 : (isTablet ? 320.0 : 350.0);
        
        return Container(
          padding: EdgeInsets.all(padding),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF6EB),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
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
                    'Top 10 Airlines',
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1F2937),
                    ),
                  ),
                 
                ],
              ),
              SizedBox(height: topSpacing),
              SizedBox(
                height: chartHeight,
                child: CustomPaint(
                  painter: PieChartWithLabelsPainter(
                    controller,
                    availableWidth: constraints.maxWidth - (padding * 2),
                    availableHeight: chartHeight,
                    isMobile: isMobile,
                    isTablet: isTablet,
                  ),
                  child: Container(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class PieChartWithLabelsPainter extends CustomPainter {
  final ChartsController controller;
  final double availableWidth;
  final double availableHeight;
  final bool isMobile;
  final bool isTablet;

  PieChartWithLabelsPainter(
    this.controller, {
    required this.availableWidth,
    required this.availableHeight,
    required this.isMobile,
    required this.isTablet,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    
    // Calculate responsive radius based on device type
    double maxRadiusMultiplier;
    double minRadius;
    double maxRadius;
    
    if (isMobile) {
      maxRadiusMultiplier = 0.28;
      minRadius = 50.0;
      maxRadius = 70.0;
    } else if (isTablet) {
      maxRadiusMultiplier = 0.28;
      minRadius = 40.0;
      maxRadius = 85.0;
    } else {
      maxRadiusMultiplier = 0.3;
      minRadius = 40.0;
      maxRadius = 100.0;
    }
    
    final calculatedRadius = math.min(size.width, size.height) * maxRadiusMultiplier;
    final radius = calculatedRadius.clamp(minRadius, maxRadius);
    final innerRadius = radius * 0.5;

    // Calculate total value
    final total = controller.airlinesData.fold(0.0, (sum, item) => sum + item.value);

    // Colors for each airline
    final colors = [
      const Color(0xFFE8E8E8),
      const Color(0xFFF4CF3B),
      const Color(0xFF1F94FF),
      const Color(0xFF2BB7DC),
      const Color(0xFF69E99B),
      const Color(0xFF8C63DA),
      const Color(0xFFFFA02D),
      const Color(0xFF7DC8E8),
      const Color(0xFFFF928A),
      const Color(0xFF537FF1),
    ];

    double startAngle = -math.pi / 2;

    final lineExtension = isMobile ? radius * 0.35 : radius * 0.5;
    final horizontalLineLength = isMobile ? radius * 0.18 : radius * 0.25;
    
    double nameFontSize;
    double percentageFontSize;
    
    if (isMobile) {
      nameFontSize = 9.0;
      percentageFontSize = 8.0;
    } else if (isTablet) {
      nameFontSize = 10.0;
      percentageFontSize = 8.5;
    } else {
      nameFontSize = (radius * 0.14).clamp(9.0, 12.0);
      percentageFontSize = (radius * 0.12).clamp(8.0, 10.0);
    }

    final lineWidth = isMobile ? 0.8 : 1.0;
    final separatorWidth = isMobile ? 1.5 : 2.0;

    for (int i = 0; i < controller.airlinesData.length; i++) {
      final data = controller.airlinesData[i];
      final sweepAngle = (data.value / total) * 2 * math.pi;
      final middleAngle = startAngle + sweepAngle / 2;

      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.fill;

      final path = Path();
      path.moveTo(center.dx, center.dy);
      path.arcTo(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
      );
      path.close();

      canvas.drawPath(path, paint);

      final innerPaint = Paint()
        ..color = const Color(0xFFFEF6EB) 
        ..style = PaintingStyle.fill;

      canvas.drawCircle(center, innerRadius, innerPaint);

      final separatorPaint = Paint()
        ..color = const Color(0xFFFEF6EB) 
        ..strokeWidth = separatorWidth
        ..style = PaintingStyle.stroke;

      canvas.drawLine(
        center,
        Offset(
          center.dx + radius * math.cos(startAngle),
          center.dy + radius * math.sin(startAngle),
        ),
        separatorPaint,
      );

      final lineStartX = center.dx + radius * math.cos(middleAngle);
      final lineStartY = center.dy + radius * math.sin(middleAngle);
      final lineMiddleX = center.dx + (radius + lineExtension) * math.cos(middleAngle);
      final lineMiddleY = center.dy + (radius + lineExtension) * math.sin(middleAngle);

      final linePaint = Paint()
        ..color = Colors.grey.shade400
        ..strokeWidth = lineWidth;

      canvas.drawLine(
        Offset(lineStartX, lineStartY),
        Offset(lineMiddleX, lineMiddleY),
        linePaint,
      );

      final horizontalLineX = lineMiddleX + 
          (math.cos(middleAngle) > 0 ? horizontalLineLength : -horizontalLineLength);

      canvas.drawLine(
        Offset(lineMiddleX, lineMiddleY),
        Offset(horizontalLineX, lineMiddleY),
        linePaint,
      );

      final textSpan = TextSpan(
        children: [
          TextSpan(
            text: '${data.name}\n',
            style: TextStyle(
              color: const Color(0xFF2C3E50),
              fontSize: nameFontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            text: '${data.percentage.toStringAsFixed(2)}%',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: percentageFontSize,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      );

      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
        textAlign: math.cos(middleAngle) > 0 ? TextAlign.left : TextAlign.right,
      );

      final textMaxWidth = isMobile ? size.width * 0.32 : size.width * 0.25;
      textPainter.layout(maxWidth: textMaxWidth);

      final textPadding = isMobile ? 3.0 : 5.0;
      final textOffset = Offset(
        math.cos(middleAngle) > 0 
            ? horizontalLineX + textPadding
            : horizontalLineX - textPainter.width - textPadding,
        lineMiddleY - textPainter.height / 2,
      );

      textPainter.paint(canvas, textOffset);

      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}