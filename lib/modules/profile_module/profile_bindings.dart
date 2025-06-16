import 'package:attandenceapp/modules/profile_module/profile_controller.dart';
import 'package:get/get.dart';

class ProfileBindings implements Bindings{
  @override
  void dependencies(){
    Get.put(ProfileController());
  }
}