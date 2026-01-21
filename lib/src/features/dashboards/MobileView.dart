import 'package:desktopside/src/controllers/dashboard_controller/charts_controller.dart';
import 'package:desktopside/src/controllers/dashboard_controller/dashboard_controller.dart';
import 'package:desktopside/src/controllers/dashboard_controller/leadsController.dart';
import 'package:desktopside/src/widgets/dashboard/TopSectorsChart.dart';
import 'package:desktopside/src/widgets/dashboard/dashboard_header.dart';
import 'package:desktopside/src/widgets/dashboard/horizontal_time_filter.dart';
import 'package:desktopside/src/widgets/dashboard/monthly_booking_trends_chart.dart';
import 'package:desktopside/src/widgets/dashboard/pax_flight_reminders.dart';
import 'package:desktopside/src/widgets/dashboard/recent_leads.dart';
import 'package:desktopside/src/widgets/dashboard/stat_card.dart';
import 'package:desktopside/src/widgets/dashboard/top_airlines_chart.dart';
import 'package:desktopside/src/widgets/dashboard/upcoming_trips.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardPageMobile extends StatelessWidget {
  DashboardPageMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();
    final leadsController = Get.find<LeadsController>();
    final chartsController = Get.find<ChartsController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: DashboardHeader(isMobile: true),
              ),

              // Stats card container with time filter
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Container(
                  padding: const EdgeInsets.all(16),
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
                    children: [
                      // Time filter buttons on top
                      HorizontalTimeFilter(controller: controller),
                      const SizedBox(height: 16),
                      // Stats card 2x2 grid
                      Obx(() {
                        if (controller.stats.isEmpty) {
                          return const SizedBox(
                            height: 200,
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.9,
                          ),
                          itemCount: controller.stats.length,
                          itemBuilder: (context, index) {
                            return StatCard(model: controller.stats[index]);
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),


              
             
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: PaxFlightReminders(),
              ),

              // Trip Analysis / Monthly Booking Trends
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: MonthlyBookingTrendsChart(),
              ),

              // Top 10 Airlines Chart
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: TopAirlinesChart(controller: chartsController),
              ),

              // Upcoming Trips
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: UpcomingTrips(),
              ),

              // Top 10 Sectors Chart
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Topsectorschart(controller: leadsController),
              ),

              // Recent Bookings (Recent Leads)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: RecentLeads(controller: leadsController),
              ),
            ],
          ),
        ),
      ),
    );
  }
}