import 'package:desktopside/src/controllers/dashboard_controller/charts_controller.dart';
import 'package:desktopside/src/controllers/dashboard_controller/dashboard_controller.dart';
import 'package:desktopside/src/controllers/dashboard_controller/leadsController.dart';
import 'package:desktopside/src/widgets/dashboard/LeadStatusDistribution.dart';
import 'package:desktopside/src/widgets/dashboard/TopSectorsChart.dart';
import 'package:desktopside/src/widgets/dashboard/agent_performance_chart.dart';
import 'package:desktopside/src/widgets/dashboard/dashboard_header.dart';
import 'package:desktopside/src/widgets/dashboard/monthly_booking_trends_chart.dart';
import 'package:desktopside/src/widgets/dashboard/pax_flight_reminders.dart';
import 'package:desktopside/src/widgets/dashboard/recent_leads.dart';
import 'package:desktopside/src/widgets/dashboard/stat_card.dart';
import 'package:desktopside/src/widgets/dashboard/top_airlines_chart.dart';
import 'package:desktopside/src/widgets/dashboard/vertical_time_filter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardPageDesktop extends StatelessWidget {
  const DashboardPageDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();
    final leadsController = Get.find<LeadsController>();
    final chartsController = Get.find<ChartsController>();

    return Container(
      color: const Color(0xFFF5F5F5),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 28, 12),
              child: DashboardHeader(isMobile: false),
            ),

            // Stats card container with time filter
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 28, 12), 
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
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Stats cards (4 in a row)
                      Expanded(
                        flex: 4,
                        child: Obx(
                          () => Row(
                            children: controller.stats.map((cardModel) {
                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 20),
                                  child: StatCard(model: cardModel),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),

                      // Time filter buttons (vertical on the right)
                      VerticalTimeFilter(controller: controller),
                    ],
                  ),
                ),
              ),
            ),

            // Monthly Booking Trends Chart (full width)
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 28, 12), 
              child: const MonthlyBookingTrendsChart(),
            ),

            // Top Airlines and Agent Performance (side by side)
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 28, 12), 
              child: SizedBox(
                height: 412,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TopAirlinesChart(controller: chartsController),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: AgentPerformanceChart(
                        controller: chartsController,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Pax Flight Reminders (full width table)
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 28, 12), 
              child: PaxFlightReminders(),
            ),

            // Lead Status Distribution and Top Sectors (side by side)
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 28, 12), 
              child: SizedBox(
                height: 420,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: LeadStatusDistribution(
                        controller: leadsController,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Topsectorschart(controller: leadsController),
                    ),
                  ],
                ),
              ),
            ),

            // Recent Leads (full width table)
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 28, 12),
              child: RecentLeads(controller: leadsController),
            ),
          ],
        ),
      ),
    );
  }
}