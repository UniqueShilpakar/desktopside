import 'package:get/get.dart';

class QueryManagementController extends GetxController {
  final selectedTabIndex = 0.obs;

  final List<String> tabs = [
    'Query',
    'Refund',
    'Reissue',
    'DateX',
    'Group',
    'Ticket',
  ];

  void selectTab(int index) {
    selectedTabIndex.value = index;
    Get.snackbar(
      'Tab Changed',
      'Selected: ${tabs[index]}',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  String get currentTabName => tabs[selectedTabIndex.value];
}