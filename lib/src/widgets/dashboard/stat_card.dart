import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../models/stat_card_model.dart';

class StatCard extends StatelessWidget {
  final StatCardModel model;

  const StatCard({
    Key? key,
    required this.model,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isWhiteBackground = model.backgroundColor == Colors.white;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    
    return Container(
      decoration: BoxDecoration(
        color: model.borderColor ?? const Color(0xFFFEF6EB),
        borderRadius: BorderRadius.circular(isMobile ? 20 : 16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.only(left: 4),
        decoration: BoxDecoration(
          color: model.backgroundColor,
          borderRadius: BorderRadius.circular(isMobile ? 20 : 16),
        ),
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // SVG Icon
            SvgPicture.asset(
              model.iconPath,
              width: isMobile ? 36 : 40,
              height: isMobile ? 36 : 40,
              colorFilter: ColorFilter.mode(
                model.iconColor,
                BlendMode.srcIn,
              ),
            ),
            
            // Title and Value section
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  model.title,
                  style: TextStyle(
                    fontSize: isMobile ? 9 : 10,
                    fontWeight: FontWeight.w600,
                    color: isWhiteBackground ? Colors.grey[600] : Colors.white.withValues(alpha: 0.9),
                    letterSpacing: 0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: isMobile ? 6 : 8),
                
                // Value
                Text(
                  model.value,
                  style: TextStyle(
                    fontSize: isMobile ? 32 : 34,
                    fontWeight: FontWeight.bold,
                    color: isWhiteBackground ? const Color(0xFF1E3A8A) : Colors.white,
                    height: 1.1,
                  ),
                ),
              ],
            ),
            
            // Change indicator
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(isMobile ? 3 : 4),
                  decoration: BoxDecoration(
                    color: isWhiteBackground
                        ? (model.isPositive 
                            ? Colors.green.withValues(alpha: 0.1)
                            : Colors.red.withValues(alpha: 0.1))
                        : Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Icon(
                    model.isPositive
                        ? Icons.arrow_upward
                        : Icons.arrow_downward,
                    size: isMobile ? 11 : 14,
                    color: isWhiteBackground 
                        ? (model.isPositive ? Colors.green[700] : Colors.red[700])
                        : Colors.white,
                  ),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    model.change,
                    style: TextStyle(
                      fontSize: isMobile ? 10 : 12,
                      color: isWhiteBackground 
                          ? (model.isPositive ? Colors.green[700] : Colors.red[700])
                          : Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}