import 'package:desktopside/src/widgets/appbar/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:desktopside/src/controllers/dashboard_controller/sidebarController.dart';
import 'package:desktopside/src/widgets/sidebar/customsidebar.dart';

class HomePage extends StatelessWidget {
  final Widget child;

  const HomePage({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Sidebarcontroller());
    final screenWidth = MediaQuery.of(context).size.width;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.updateSidebarState(screenWidth);
    });

    final isMobile = screenWidth < 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      drawer: isMobile ? Drawer(child: CustomSidebar()) : null,
      body: Row(
        children: [
          if (!isMobile) CustomSidebar(),
          if (!isMobile) const SizedBox(width: 20),

          Expanded(
            child: Column(
              children: [
                // CustomAppBar
                CustomAppBar(),

                // Main content area - NO extra padding
                Expanded(
                  child: Container(
                    color: const Color(0xFFF5F5F5),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}