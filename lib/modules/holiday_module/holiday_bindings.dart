import 'package:attandenceapp/modules/holiday_module/holiday_controller.dart';
import 'package:get/get.dart';

class HolidayBindings implements Bindings{
  @override
  void dependencies(){
    Get.put(HolidayController());
  }
}