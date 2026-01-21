import 'package:get/get.dart';
import '../../controllers/dashboard_controller/dashboard_controller.dart';
import '../../controllers/dashboard_controller/sidebarController.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<Sidebarcontroller>(() => Sidebarcontroller());
  }
}