
import 'package:desktopside/src/controllers/dashboard_controller/charts_controller.dart';
import 'package:desktopside/src/controllers/dashboard_controller/dashboard_controller.dart';
import 'package:desktopside/src/controllers/dashboard_controller/leadsController.dart';
import 'package:desktopside/src/widgets/dashboard/LeadStatusDistribution.dart';
import 'package:desktopside/src/widgets/dashboard/TopSectorsChart.dart';
import 'package:desktopside/src/widgets/dashboard/agent_performance_chart.dart';
import 'package:desktopside/src/widgets/dashboard/dashboard_header.dart';
import 'package:desktopside/src/widgets/dashboard/horizontal_time_filter.dart';
import 'package:desktopside/src/widgets/dashboard/monthly_booking_trends_chart.dart';
import 'package:desktopside/src/widgets/dashboard/pax_flight_reminders.dart';
import 'package:desktopside/src/widgets/dashboard/recent_leads.dart';
import 'package:desktopside/src/widgets/dashboard/stat_card.dart';
import 'package:desktopside/src/widgets/dashboard/top_airlines_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardPageTablet extends StatelessWidget {
  DashboardPageTablet({super.key}); 

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());
    final leadsController = Get.put(LeadsController());
    final chartsController = Get.put(ChartsController());

    return Container(
      color: const Color(0xFFF5F5F5),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 85, 20),
              child: DashboardHeader(isMobile: false),
            ),

            // Stats card container
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
              child: Container(
                padding: const EdgeInsets.all(20),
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
                    const SizedBox(height: 20),
                    // Stats card 2x2 grid
                    Obx(() => GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            childAspectRatio: 1.2,
                          ),
                          itemCount: controller.stats.length,
                          itemBuilder: (context, index) {
                            return StatCard(model: controller.stats[index]);
                          },
                        )),
                  ],
                ),
              ),
            ),

            // Pax Flight Reminders
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
              child: PaxFlightReminders(),
            ),

            // Monthly Booking Trends
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
              child: const MonthlyBookingTrendsChart(),
            ),

            // Charts Row
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 412,
                      child: TopAirlinesChart(controller: chartsController),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Container(
                      height: 412,
                      child: AgentPerformanceChart(controller: chartsController),
                    ),
                  ),
                ],
              ),
            ),

            // Lead Status Distribution and Top Sectors
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 400,
                      child: LeadStatusDistribution(
                        controller: leadsController,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Container(
                      height: 400,
                      child: Topsectorschart(controller: leadsController),
                    ),
                  ),
                ],
              ),
            ),

            // Recent Leads
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
              child: RecentLeads(controller: leadsController),
            ),
          ],
        ),
      ),
    );
  }
}