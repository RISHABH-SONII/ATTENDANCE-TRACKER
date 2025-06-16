import 'package:attandenceapp/modules/login_module/login_controller.dart';
import 'package:get/get.dart';

class LoginBindings implements Bindings{
  @override
  void dependencies(){
    Get.put(LoginController());
  }
}