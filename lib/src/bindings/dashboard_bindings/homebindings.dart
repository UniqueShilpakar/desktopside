
import 'package:desktopside/src/controllers/dashboard_controller/sidebarController.dart';
import 'package:get/get.dart';


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Sidebarcontroller>(() => Sidebarcontroller());
  }
}


