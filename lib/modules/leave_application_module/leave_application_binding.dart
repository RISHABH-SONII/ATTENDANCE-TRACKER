import 'package:attandenceapp/modules/leave_application_module/leave_application_controller.dart';
import 'package:get/get.dart';

class LeaveApplicationBinding implements Bindings{
  @override
  void dependencies(){
    Get.put(LeaveApplicationController());
  }
}