
import 'package:desktopside/src/controllers/dashboard_controller/upcoming_trips_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpcomingTrips extends StatelessWidget {
  const UpcomingTrips({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpcomingTripsController());
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      padding: EdgeInsets.all(isMobile ? 20:24),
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
        children: [
          //header and titke and new trip button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Upcomming Trips',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 20,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1F2937),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => controller.addNewTrip(), 
                icon: const Icon(Icons.add, size: 18),
                label: const Text('New Trip'),
                style: OutlinedButton.styleFrom(
                   foregroundColor: const Color(0xFF1E3A8A),
                  side: const BorderSide(
                    color: Color(0xFF1E3A8A),
                    width: 2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
                ),
            ],
          ),
          const SizedBox(height: 20),

            // Table header
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'Activity',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E3A8A),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Date',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E3A8A),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Status',
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E3A8A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Trip items list
          Obx(() => ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.trips.length,
                separatorBuilder: (context, index) => const Divider(
                  height: 24,
                  color: Colors.grey,
                ),
                itemBuilder: (context, index) {
                  final trip = controller.trips[index];
                  return _buildTripItem(
                    trip.activity,
                    trip.date,
                    trip.status,
                  );
                },
              )),
        ],
      ),
    );
  }

  Widget _buildTripItem(
    String activity,
    String date,
    TripStatus status,
  ) {
    return Row(
      children: [
        // Activity
        Expanded(
          flex: 3,
          child: Text(
            activity,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
        // Date
        Expanded(
          flex: 2,
          child: Text(
            date,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
        // Status badge
        Expanded(
          flex: 2,
          child: Align(
            alignment: Alignment.centerRight,
            child: _buildStatusBadge(status),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(TripStatus status) {
    Color statusColor;
    String statusText;

    switch (status) {
      case TripStatus.confirmed:
        statusColor = Colors.green;
        statusText = 'Confirmed';
        break;
      case TripStatus.pending:
        statusColor = Colors.orange;
        statusText = 'Pending';
        break;
      case TripStatus.processing:
        statusColor = Colors.blue;
        statusText = 'Processing';
        break;
      case TripStatus.cancelled:
        statusColor = Colors.red;
        statusText = 'Cancelled';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        statusText,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: statusColor,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}