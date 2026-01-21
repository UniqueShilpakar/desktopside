import 'package:desktopside/src/controllers/dashboard_controller/pax_reminders_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaxFlightReminders extends StatelessWidget {
  const PaxFlightReminders({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaxRemindersController());
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF5),
        borderRadius: BorderRadius.circular(12),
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
        children: [
          Text(
            'Pax Flight Reminders',
            style: TextStyle(
              fontSize: isMobile ? 16 : 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E3A5F),
              fontStyle: FontStyle.italic,
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          isMobile
              ? _buildMobileView(controller)
              : _buildDesktopView(controller),
        ],
      ),
    );
  }

  Widget _buildDesktopView(PaxRemindersController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(const Color(0xFF113C7C)),
        dataRowMinHeight: 50,
        dataRowMaxHeight: 50,
        columnSpacing: 20,
        horizontalMargin: 0,
        columns: const [
          DataColumn(
            label: Text(
              'SN',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'PAX NAME',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'FLIGHT_TIME',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'ROUTE',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Payment_Status',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'CHANNEL',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'ACTIONS',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'COUNTDOWN',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
        rows: controller.reminders.map((reminder) {
          return DataRow(
            cells: [
              DataCell(Text(
                reminder.sn,
                style: const TextStyle(fontSize: 13),
              )),
              DataCell(Text(
                reminder.paxName,
                style: const TextStyle(fontSize: 13),
              )),
              DataCell(Text(
                reminder.flightTime,
                style: const TextStyle(fontSize: 13),
              )),
              DataCell(Text(
                reminder.route,
                style: const TextStyle(fontSize: 13),
              )),
              DataCell(_buildStatusBadge(reminder.paymentStatus)),
              DataCell(Text(
                reminder.channel,
                style: const TextStyle(fontSize: 13),
              )),
              DataCell(_buildActionButton(reminder.action)),
              DataCell(Text(
                reminder.countdown ?? '',
                style: TextStyle(
                  fontSize: 12,
                  color: _getCountdownColor(reminder.countdown),
                ),
              )),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMobileView(PaxRemindersController controller) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.reminders.length,
      itemBuilder: (context, index) {
        final reminder = controller.reminders[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E5BA8),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          reminder.sn,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        reminder.paxName,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C3E50),
                        ),
                      ),
                    ],
                  ),
                  _buildStatusBadge(reminder.paymentStatus),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildInfoChip('FLIGHT_TIME', reminder.flightTime),
                  const SizedBox(width: 8),
                  _buildInfoChip('ROUTE', reminder.route),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildInfoChip('Pay_Status', reminder.paymentStatus),
                  const SizedBox(width: 8),
                  _buildInfoChip('CHANNEL', reminder.channel),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionButton(reminder.action),
                  if (reminder.countdown != null)
                    Text(
                      reminder.countdown!,
                      style: TextStyle(
                        fontSize: 11,
                        color: _getCountdownColor(reminder.countdown),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoChip(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          '$label: $value',
          style: const TextStyle(fontSize: 10),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'paid':
        bgColor = const Color(0xFFB8E6B8);
        textColor = const Color(0xFF2E7D32);
        break;
      case 'bill to psa':
        bgColor = const Color(0xFFFFD59E);
        textColor = const Color(0xFFE65100);
        break;
      case 'due':
        bgColor = const Color(0xFFFFB3B3);
        textColor = const Color(0xFFC62828);
        break;
      default:
        bgColor = Colors.grey.shade200;
        textColor = Colors.black87;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildActionButton(String action) {
    return TextButton(
      onPressed: () {
        // Handle action
      },
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        action,
        style: const TextStyle(
          color: Color(0xFF5B6FD8),
          fontSize: 12,
          fontWeight: FontWeight.w600,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }

  Color _getCountdownColor(String? countdown) {
    if (countdown == null) return Colors.grey;
    if (countdown.contains('6 hrs') || countdown.contains('20 hrs')) {
      return Colors.orange;
    } else if (countdown.contains('32 hrs') || countdown.contains('48 hrs')) {
      return Colors.orange.shade300;
    }
    return Colors.green.shade600;
  }
}