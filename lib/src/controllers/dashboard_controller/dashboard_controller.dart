import 'package:desktopside/src/models/pax_reminder_model.dart';
import 'package:desktopside/src/models/stat_card_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class DashboardController extends GetxController {
  // Time filter
  var selectedTimeFilter = 'Monthly'.obs;

  // Stats data
  var stats = <StatCardModel>[].obs;

  // Pax reminders
  var paxReminders = <PaxReminderModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  void loadDashboardData() {
    stats.value = [
      StatCardModel(
        iconPath: 'assets/icons/plane.svg',
        title: 'TOTAL BOOKINGS',
        value: '2,847',
        change: '19% from last month',
        isPositive: true,
        borderColor: const Color(0xFF1E5BA8),
        backgroundColor: const Color(0xFF1E5BA8),
        iconColor: Colors.orange,
      ),
      StatCardModel(
        iconPath: 'assets/icons/vector.svg',
        title: 'TOTAL PASSENGERS',
        value: '5900',
        change: '27% from last month',
        isPositive: true,
        borderColor: const Color(0xFF1E5BA8),
        backgroundColor: Colors.white,
        iconColor: const Color(0xFF1E5BA8),
      ),
      StatCardModel(
        iconPath: 'assets/icons/revenue.svg',
        title: 'REVENUE (NPR)',
        value: '50M',
        change: '3% from last month',
        isPositive: true,
        borderColor: Colors.orange,
        backgroundColor: Colors.white,
        iconColor: Color(0xFF1E5BA8),
      ),
      StatCardModel(
        iconPath: 'assets/icons/plane.svg',
        title: 'ACTIVE LEADS',
        value: '490',
        change: '3% from last month',
        isPositive: false,
        borderColor: Colors.green,
        backgroundColor: Colors.white,
        iconColor: const Color(0xFF1E5BA8),
      ),
    ];

  
  }

  void changeTimeFilter(String filter) {
    selectedTimeFilter.value = filter;
    Get.snackbar(
      'Filter Changed',
      'Selected: $filter',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  void performAction(String action, String paxName) {
    Get.snackbar(
      'Action',
      '$action for $paxName',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}