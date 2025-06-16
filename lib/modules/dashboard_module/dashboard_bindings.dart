import 'package:attandenceapp/modules/dashboard_module/dashboard_controller.dart';
import 'package:get/get.dart';

class DashboardBindings implements Bindings {
  @override
  void dependencies() {
    Get.put(DashBoardController());
  }
}
