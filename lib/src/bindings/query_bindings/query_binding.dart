import 'package:get/get.dart';
import '../../controllers/query_controller/query_management_controller.dart';
import '../../controllers/dashboard_controller/sidebarController.dart';

class QueryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QueryManagementController>(() => QueryManagementController());
    Get.lazyPut<Sidebarcontroller>(() => Sidebarcontroller());
  }
}