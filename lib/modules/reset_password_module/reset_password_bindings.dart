import 'package:attandenceapp/modules/reset_password_module/reset_password_controller.dart';
import 'package:get/get.dart';

class ResetPasswordBindings implements Bindings{
  @override
  void dependencies(){
    Get.put(ResetPasswordController());
  }
}