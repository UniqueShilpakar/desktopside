import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/dashboard_controller/pax_reminders_controller.dart';

class PaxFlightReminders extends StatelessWidget {
  const PaxFlightReminders({super.key});

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Colors.green;
      case 'bill to psa':
        return Colors.orange;
      case 'due':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaxRemindersController());
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1024;
    final isDesktop = screenWidth >= 1024;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF6EB),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pax Flight Reminders',
            style: TextStyle(
              color: const Color(0xFF1F2937),
              fontSize: isMobile ? 16 : 18,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 16),
          isMobile 
            ? _buildMobileView(controller) 
            : isTablet 
              ? _buildTabletView(controller)
              : _buildDesktopView(controller),
        ],
      ),
    );
  }

  Widget _buildMobileView(PaxRemindersController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        children: [
          // Custom Header Row with white dividers
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF113C7C),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  _buildMobileHeaderCell('SN', 80),
                  _buildHeaderDivider(),
                  _buildMobileHeaderCell('PAX NAME', 150),
                  _buildHeaderDivider(),
                  _buildMobileHeaderCell('FLIGHT_TIME', 120),
                  _buildHeaderDivider(),
                  _buildMobileHeaderCell('ROUTE', 120),
                  _buildHeaderDivider(),
                  _buildMobileHeaderCell('Pay_Status', 116),
                  _buildHeaderDivider(),
                  _buildMobileHeaderCell('CHANNEL', 100),
                  _buildHeaderDivider(),
                  _buildMobileHeaderCell('ACTIONS', 120),
                ],
              ),
            ),
          ),
          // Data rows without vertical dividers
          ...controller.reminders.asMap().entries.map((entry) {
            final index = entry.key;
            final reminder = entry.value;
            final isEvenRow = (index + 1) % 2 == 0;
            
            return Container(
              height: 50,
              decoration: BoxDecoration(
                color: isEvenRow ? const Color(0xFFE7ECF2) : Colors.transparent,
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey.shade300,
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  _buildMobileDataCell(reminder.sn, 80),
                  _buildMobileDataCell(reminder.paxName, 150),
                  _buildMobileDataCell(reminder.flightTime, 120),
                  _buildMobileDataCell(reminder.route, 120),
                  _buildMobileStatusCell(reminder.paymentStatus),
                  _buildMobileDataCell(reminder.channel, 100),
                  _buildMobileActionCell(reminder.action, reminder.paxName),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildDesktopView(PaxRemindersController controller) {
    return Column(
      children: [
        // Custom Header Row with white dividers
        Container(
          decoration: const BoxDecoration(
            color: Color(0xFF113C7C),
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                _buildDesktopHeaderCell('SN'),
                _buildHeaderDivider(),
                _buildDesktopHeaderCell('PAX NAME'),
                _buildHeaderDivider(),
                _buildDesktopHeaderCell('FLIGHT_TIME'),
                _buildHeaderDivider(),
                _buildDesktopHeaderCell('ROUTE'),
                _buildHeaderDivider(),
                _buildDesktopHeaderCell('PAYMENT_STATUS'),
                _buildHeaderDivider(),
                _buildDesktopHeaderCell('CHANNEL'),
                _buildHeaderDivider(),
                _buildDesktopHeaderCell('ACTIONS'),
                _buildHeaderDivider(),
                _buildDesktopHeaderCell('COUNTDOWN'),
              ],
            ),
          ),
        ),
        // Data rows WITHOUT any vertical dividers
        ...controller.reminders.asMap().entries.map((entry) {
          final index = entry.key;
          final reminder = entry.value;
          final isEvenRow = (index + 1) % 2 == 0;
          
          return Container(
            height: 50,
            decoration: BoxDecoration(
              color: isEvenRow ? const Color(0xFFE7ECF2) : Colors.transparent,
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.shade300,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                _buildDesktopDataCell(reminder.sn),
                _buildDesktopDataCell(reminder.paxName),
                _buildDesktopDataCell(reminder.flightTime),
                _buildDesktopDataCell(reminder.route),
                _buildDesktopStatusCell(reminder.paymentStatus),
                _buildDesktopDataCell(reminder.channel),
                _buildDesktopActionCell(reminder.action, reminder.paxName),
                _buildDesktopCountdownCell(reminder.countdown),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildTabletView(PaxRemindersController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        children: [
          // Custom Header Row with white dividers
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF113C7C),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  _buildTabletHeaderCell('SN', 70),
                  _buildHeaderDivider(),
                  _buildTabletHeaderCell('PAX NAME', 140),
                  _buildHeaderDivider(),
                  _buildTabletHeaderCell('FLIGHT_TIME', 110),
                  _buildHeaderDivider(),
                  _buildTabletHeaderCell('ROUTE', 110),
                  _buildHeaderDivider(),
                  _buildTabletHeaderCell('PAYMENT_STATUS', 130),
                  _buildHeaderDivider(),
                  _buildTabletHeaderCell('CHANNEL', 100),
                  _buildHeaderDivider(),
                  _buildTabletHeaderCell('ACTIONS', 110),
                  _buildHeaderDivider(),
                  _buildTabletHeaderCell('COUNTDOWN', 110),
                ],
              ),
            ),
          ),
          // Data rows without vertical dividers
          ...controller.reminders.asMap().entries.map((entry) {
            final index = entry.key;
            final reminder = entry.value;
            final isEvenRow = (index + 1) % 2 == 0;
            
            return Container(
              height: 50,
              decoration: BoxDecoration(
                color: isEvenRow ? const Color(0xFFE7ECF2) : Colors.transparent,
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey.shade300,
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  _buildTabletDataCell(reminder.sn, 70),
                  _buildTabletDataCell(reminder.paxName, 140),
                  _buildTabletDataCell(reminder.flightTime, 110),
                  _buildTabletDataCell(reminder.route, 110),
                  _buildTabletStatusCell(reminder.paymentStatus),
                  _buildTabletDataCell(reminder.channel, 100),
                  _buildTabletActionCell(reminder.action, reminder.paxName),
                  _buildTabletCountdownCell(reminder.countdown),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  // Mobile view helper widgets
  Widget _buildMobileHeaderCell(String text, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildMobileDataCell(String text, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(fontSize: 13),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildMobileStatusCell(String status) {
    return Container(
      width: 116,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: _getStatusColor(status).withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          status,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _getStatusColor(status),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildMobileActionCell(String action, String paxName) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: () {
          print('$action for $paxName');
        },
        child: Text(
          action,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF5B6FD8),
            fontSize: 12,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }

  // Desktop view helper widgets
  Widget _buildDesktopHeaderCell(String text) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildDesktopDataCell(String text) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(fontSize: 13),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildDesktopStatusCell(String status) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        alignment: Alignment.center,
        child: Container(
          width: 100,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _getStatusColor(status).withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            status,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _getStatusColor(status),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopActionCell(String action, String paxName) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: () {
            print('$action for $paxName');
          },
          child: Text(
            action,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF5B6FD8),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopCountdownCell(String? countdown) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        alignment: Alignment.center,
        child: Text(
          countdown ?? '',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            color: countdown != null && 
                (countdown.contains('6 hrs') || 
                 countdown.contains('20 hrs') || 
                 countdown.contains('32 hrs'))
                ? Colors.orange
                : Colors.green.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // Shared helper widget
  Widget _buildHeaderDivider() {
    return Container(
      width: 1,
      color: Colors.white.withValues(alpha: 0.3),
    );
  }

  // Tablet view helper widgets
  Widget _buildTabletHeaderCell(String text, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTabletDataCell(String text, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(fontSize: 13),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTabletStatusCell(String status) {
    return Container(
      width: 130,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: _getStatusColor(status).withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          status,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _getStatusColor(status),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildTabletActionCell(String action, String paxName) {
    return Container(
      width: 110,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: () {
          print('$action for $paxName');
        },
        child: Text(
          action,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF5B6FD8),
            fontSize: 12,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }

  Widget _buildTabletCountdownCell(String? countdown) {
    return Container(
      width: 110,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      child: Text(
        countdown ?? '',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 12,
          color: countdown != null && 
              (countdown.contains('6 hrs') || 
               countdown.contains('20 hrs') || 
               countdown.contains('32 hrs'))
              ? Colors.orange
              : Colors.green.shade600,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}