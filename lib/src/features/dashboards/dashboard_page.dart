import 'package:desktopside/src/features/dashboards/mobileview.dart';
import 'package:desktopside/src/features/dashboards/desktopview.dart';
import 'package:desktopside/src/features/dashboards/tabletview.dart';
import 'package:desktopside/src/controllers/dashboard_controller/charts_controller.dart';
import 'package:desktopside/src/controllers/dashboard_controller/dashboard_controller.dart';
import 'package:desktopside/src/controllers/dashboard_controller/leadsController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controllers ONCE here
    Get.put(DashboardController());
    Get.put(LeadsController());
    Get.put(ChartsController());
    
    return LayoutBuilder(  
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;

        // Mobile view (< 600px)
        if (screenWidth < 600) {
          return DashboardPageMobile();
        }
        // Tablet view (600px - 1024px)
        else if (screenWidth >= 600 && screenWidth < 1024) {
          return DashboardPageTablet();
        }
        // Desktop view (>= 1024px)
        else {
          return DashboardPageDesktop();
        }
      },
    );
  }
}