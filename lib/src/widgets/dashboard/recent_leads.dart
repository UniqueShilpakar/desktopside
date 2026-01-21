import 'package:desktopside/src/controllers/dashboard_controller/leadsController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class RecentLeads extends StatelessWidget {
  final LeadsController controller;
  const RecentLeads({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1024;
        final isDesktop = constraints.maxWidth >= 1024;

        return Container(
          padding: EdgeInsets.all(isMobile ? 16 : 24),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF6EB), 
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Bookings',
                    style: TextStyle(
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: const Color(0xFF1F2937),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFCCD8E6),
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 20,
                        vertical: isMobile ? 10 : 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Search',
                      style: TextStyle(
                        color: const Color(0xFF1E3A8A),
                        fontSize: isMobile ? 13 : 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 16 : 20),

              // Conditional rendering based on screen size
              if (isDesktop)
                _buildDesktopTable()
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: _buildScrollableTable(isMobile, isTablet),
                ),
            ],
          ),
        );
      },
    );
  }

  //Desktop table - uses FlexColumnWidth to fill available space
  Widget _buildDesktopTable() {
    return Obx(
      () => Table(
        columnWidths: const {
          0: FlexColumnWidth(0.8),   // PNR
          1: FlexColumnWidth(1.8),   // PASSENGER NAME
          2: FlexColumnWidth(1.3),   // AIRLINE
          3: FlexColumnWidth(1.3),   // SECTOR
          4: FlexColumnWidth(1.3),   // DEPARTURE DATE
          5: FlexColumnWidth(0.9),   // AGENT
          6: FlexColumnWidth(1.1),   // STATUS
          7: FlexColumnWidth(1.2),   // AMOUNT
        },
        border: TableBorder(
          horizontalInside: BorderSide(
            color: const Color(0xFFE5E7EB),
            width: 1,
          ),
        ),
        children: [
          // Header row
          TableRow(
            decoration: const BoxDecoration(color: Color(0xFFCCD8E6)),
            children: [
              _buildHeaderCell('PNR'),
              _buildHeaderCell('PASSENGER NAME'),
              _buildHeaderCell('AIRLINE'),
              _buildHeaderCell('SECTOR'),
              _buildHeaderCell('DEPARTURE DATE'),
              _buildHeaderCell('AGENT'),
              _buildHeaderCell('STATUS'),
              _buildHeaderCell('AMOUNT (NPR)'),
            ],
          ),
          // Data rows
          ...controller.recentLeads.map((lead) {
            return TableRow(
              children: [
                _buildDataCell(lead.pnr, bold: true),
                _buildDataCell(lead.passengerName),
                _buildDataCell(lead.airline),
                _buildDataCell(lead.sector),
                _buildDataCell(lead.departureDate),
                _buildDataCell(lead.agent),
                _buildStatusCell(lead.status, lead.statusColor),
                _buildDataCell(
                  NumberFormat('#,##,###').format(lead.amount),
                  align: TextAlign.center,
                ),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  // Scrollable table for mobile/tablet 
  Widget _buildScrollableTable(bool isMobile, bool isTablet) {
    return Obx(
      () => SizedBox(
        width: isMobile ? 900 : 950,
        child: Table(
          columnWidths: const {
            0: FixedColumnWidth(80),   // PNR
            1: FixedColumnWidth(150),  // PASSENGER NAME
            2: FixedColumnWidth(120),  // AIRLINE
            3: FixedColumnWidth(120),  // SECTOR
            4: FixedColumnWidth(120),  // DEPARTURE DATE
            5: FixedColumnWidth(80),   // AGENT
            6: FixedColumnWidth(110),  // STATUS
            7: FixedColumnWidth(120),  // AMOUNT
          },
          border: TableBorder(
            horizontalInside: BorderSide(
              color: const Color(0xFFE5E7EB),
              width: 1,
            ),
          ),
          children: [
            // Header row
            TableRow(
              decoration: const BoxDecoration(color: Color(0xFFCCD8E6)),
              children: [
                _buildHeaderCell('PNR', compact: isMobile),
                _buildHeaderCell('PASSENGER NAME', compact: isMobile),
                _buildHeaderCell('AIRLINE', compact: isMobile),
                _buildHeaderCell('SECTOR', compact: isMobile),
                _buildHeaderCell('DEPARTURE DATE', compact: isMobile),
                _buildHeaderCell('AGENT', compact: isMobile),
                _buildHeaderCell('STATUS', compact: isMobile),
                _buildHeaderCell('AMOUNT (NPR)', compact: isMobile),
              ],
            ),
            // Data rows
            ...controller.recentLeads.map((lead) {
              return TableRow(
                children: [
                  _buildDataCell(lead.pnr, bold: true, compact: isMobile),
                  _buildDataCell(lead.passengerName, compact: isMobile),
                  _buildDataCell(lead.airline, compact: isMobile),
                  _buildDataCell(lead.sector, compact: isMobile),
                  _buildDataCell(lead.departureDate, compact: isMobile),
                  _buildDataCell(lead.agent, compact: isMobile),
                  _buildStatusCell(lead.status, lead.statusColor, compact: isMobile),
                  _buildDataCell(
                    NumberFormat('#,##,###').format(lead.amount),
                    align: TextAlign.center,
                    compact: isMobile,
                  ),
                ],
              );
             }),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String text, {bool compact = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 10 : 16,
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: compact ? 10 : 11,
          fontWeight: FontWeight.w800,
          fontStyle: FontStyle.italic,
          color: const Color(0xFF1E40AF),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildDataCell(
    String text, {
    bool bold = false,
    bool compact = false,
    TextAlign align = TextAlign.center,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 10 : 16,
      ),
      child: Text(
        text,
        textAlign: align,
        style: TextStyle(
          fontSize: compact ? 11 : 13,
          fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
          fontStyle: bold ? FontStyle.italic : FontStyle.normal,
          color: const Color(0xFF1F2937),
        ),
      ),
    );
  }

  Widget _buildStatusCell(String status, Color color, {bool compact = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 10 : 12,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          status,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: compact ? 11 : 12,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ),
    );
  }
}