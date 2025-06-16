import 'package:attandenceapp/networking/api_client.dart';
import 'package:attandenceapp/networking/dio_interceptor.dart';
import 'package:attandenceapp/routes/appPages.dart';
import 'package:attandenceapp/utils/functions.dart';
import 'package:attandenceapp/utils/myService.dart';
import 'package:attandenceapp/widgets/mySnackbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  var emailError = RxString('');
  var showLoader = false.obs;
  final myService = Get.find<MyService>();


  // Future<void> verifyEmail() async {
  //   String email = emailController.text.trim();
  //   if (email.isEmpty) {
  //      emailError.value = 'Email cannot be empty';
  //     return;
  //   }
  //   if (!myService.isValidEmail(email)) {
  //     emailError.value = 'Please enter a valid email address';
  //     return;
  //   } else {
  //     bool hasConnection = await MyFunctions.isConnected();
  //     if (!hasConnection) {
  //       showSnackbar("No Internet", "Check your connection and try again");
  //     } else {
  //       emailError.value = '';
  //       await forgetUserPassword(email);
  //     }
  //   }
  // }

  void emailVerifier()async{
    emailError.value =
        await myService.verifyEmail(emailController);
    if(emailError.value == ""){
      await forgetUserPassword(emailController.text.trim());
    }
    else{
      emailError.value = "";
    }

  }

  Future<void> forgetUserPassword(String email) async {
    showLoader.value = true;
    var apiClient = ApiClient();
    Map<String, dynamic> requestBody = {
      "email": email,
    };
    try {
      var response = await apiClient.forgetPassword(requestBody);
      if (response.status = true) {
        showSnackbar('Success', 'Reset password link sent to $email');
        showLoader.value = false;
        Get.toNamed(Routes.LOGIN);
      } else {
        showLoader.value = false;
        showSnackbar("OOPS", response.message ?? "Something went wrong");
      }
    } on DioException catch (error) {
      DioInterceptor.handleApiError(error);
    } finally {
      showLoader.value = false;
    }
  }
}
