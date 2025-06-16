import 'package:attandenceapp/data/user_data_response.dart';
import 'package:attandenceapp/networking/api_client.dart';
import 'package:attandenceapp/networking/dio_interceptor.dart';
import 'package:attandenceapp/utils/functions.dart';
import 'package:attandenceapp/utils/user_preferences.dart';
import 'package:attandenceapp/widgets/mySnackbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyService extends GetxService {
  Rx<UserDataResponse> userDetails = UserDataResponse().obs;
  late String userId;
  var showLoader = false.obs;

  var emailError = RxString('');
  final RegExp _emailRegExp = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  Future<String> verifyEmail(TextEditingController emailController)async {
    String email = emailController.text.trim();
    if (email.isEmpty) {
      return 'Email cannot be empty';
    }
    if (!isValidEmail(email)) {
      return 'Please enter a valid email address';
    } else {
      bool hasConnection = await MyFunctions.isConnected();
      if (!hasConnection) {
        showSnackbar("No Internet", "Check your connection and try again");
      } else {
        return '';
      }
    }
    return "";
  }

  bool isValidEmail(String email) {
    return _emailRegExp.hasMatch(email);
  }
  Future<void> getUserDetails(String userId) async {
    var token = await UserPref().getToken(); // Get token from preferences
    print("tokentoken: $token");
    showLoader.value = true;

    var apiClient = ApiClient();

    try {
      var value = await apiClient.userData(userId, 'Bearer $token');

      if (value.status == true) {
        userDetails.value = value;
      } else {
        showSnackbar('User Detail', value.message ?? 'Something went wrong');
      }
    } on DioException catch (error) {
      DioInterceptor.handleApiError(error); // Handle error properly
    } finally {
      showLoader.value = false;
    }
  }

  // Future<void> getUserDetails(String userId) async {
  //   var token = await UserPref().getToken();
  //   print("tokentoken$token");
  //   showLoader.value = true;
  //   var apiClient = ApiClient();
  //   try {
  //     var value = await apiClient.userData(userId);
  //     if (value.status == true) {
  //       userDetails.value = value;
  //     } else {
  //       showSnackbar('User Detail', value.message ?? 'Something went wrong');
  //     }
  //   } on DioException catch (error) {
  //     DioInterceptor.handleApiError(error);
  //   } finally {
  //     showLoader.value = false;
  //   }
  // }
}
