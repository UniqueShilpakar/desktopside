import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/query_controller/query_management_controller.dart';
import '../../widgets/query_management/query_header.dart';
import '../../widgets/query_management/query_tabs.dart';

class QueryManagementPage extends StatelessWidget {
  QueryManagementPage({super.key});

  final QueryManagementController controller = Get.put(QueryManagementController());

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Query Management Header
          QueryManagementHeader(isMobile: isMobile),

          // Query Tabs
          Obx(() => QueryTabs(
                isMobile: isMobile,
                selectedIndex: controller.selectedTabIndex.value,
                tabs: controller.tabs,
                onTabSelected: controller.selectTab,
              )),

          const SizedBox(height: 20),

          // Content Area based on selected tab
          Expanded(
            child: Obx(() => _buildTabContent(controller.currentTabName)),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent(String tabName) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.folder_open,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            '$tabName Content',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Build your $tabName page here',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}