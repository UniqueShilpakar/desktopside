import 'package:desktopside/src/features/dashboards/dashboard_page.dart';
import 'package:get/get.dart';
import '../features/dashboards/homepage.dart';
import '../features/query_management/query_management_page.dart';
import '../bindings/dashboard_bindings/dashboard_binding.dart';
import '../bindings/query_bindings/query_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.dashboard,
      page: () => HomePage(child: DashboardPage()), 
      binding: DashboardBinding(), 
    ),
    GetPage(
      name: AppRoutes.queryManagement,
      page: () => HomePage(child: QueryManagementPage()),
      binding: QueryBinding(),
    ),
  ];
}