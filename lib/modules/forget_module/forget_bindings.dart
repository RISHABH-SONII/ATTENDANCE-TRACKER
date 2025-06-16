import 'package:attandenceapp/modules/forget_module/forget_controller.dart';
import 'package:get/get.dart';

class ForgetBindings implements Bindings{
  @override
  void dependencies(){
    Get.put(ForgetController());
  }
}