// import 'package:attandenceapp/networking/api_client.dart';
// import 'package:attandenceapp/routes/appPages.dart';
// import 'package:attandenceapp/utils/functions.dart';
// import 'package:attandenceapp/utils/shared_preference_helper.dart';
// import 'package:attandenceapp/widgets/mySnackbar.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
//
// class LoginController extends GetxController {
//   TextEditingController userIdController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   var showLoader = false.obs;
//   var showPassword = false.obs;
//   //final myService = Get.find<MyService>();
//
//   @override
//   Future<void> onInit() async {
//     super.onInit();
//   }
//
//   Future<void> verifyAndLogin() async {
//     if (userIdController.text.isEmpty) {
//       showSnackbar("Email Required", "Field Cant be empty");
//     } else if (passwordController.text.isEmpty) {
//       showSnackbar("Password Required", "Field Cant be empty");
//     } else if (passwordController.text.length < 8) {
//       showSnackbar("Invalid password", "Minimum password length 8 characters");
//     } else {
//       bool hasConnection = await MyFunctions.isConnected();
//       if (!hasConnection) {
//         showSnackbar("No Internet", "Check your connection and try again");
//         return;
//       }
//       login(userIdController.text, passwordController.text);
//     }
//   }
//
//   Future<void> login(userId, password) async {
//     showLoader.value = true;
//     var apiClient = ApiClient();
//     Map<String, dynamic> requestBody = {
//       "email": userId,   // Use the correct key expected by the API
//       "password": password,
//     };
//     await apiClient.userLogin(requestBody).then((value) async {
//       if (value.success == true) {
//         print("Login Successful : ${value.message}");
//         showLoader.value = false;
//         if (value.data?.userId != null) {
//           await SharedPrefsHelper.saveUserId(value.data!.userId!);
//         } else {
//           print("Error: User ID is null");
//         }
//         // Save Token if it exists
//         if (value.data?.token != null) {
//           await SharedPrefsHelper.saveAuthToken(value.data!.token!);
//           print("Auth Token Saved: ${value.data!.token!}");
//         } else {
//           print("Error: Token is null");
//         }
//         Get.toNamed(Routes.BOTTOMNAVIGATION);
//       }
//       else{
//         showLoader.value = false;
//         showSnackbar("OOPS", value.message ?? "");
//         print("Login Inside Else : ${value.message}");
//       }
//     }).onError((error, stackTrace) {
//       showLoader.value = false;
//       String errorMessage = getCustomErrorMessage(error);
//       showSnackbar("OOPS", errorMessage ?? "");
//       print("INSIDE ERROR : ${error.toString()}");
//     });
//   }
//
//   void changeShowPasswordStatus(){
//     showPassword.value = !showPassword.value;
//   }
//
//   String getCustomErrorMessage(dynamic error) {
//     if (error is DioException) {
//       switch (error.response?.statusCode) {
//         case 400:
//           return "Bad request, check input";
//         case 401:
//           return "Unauthorized, check credentials";
//         case 403:
//           return "Access forbidden";
//         case 404:
//           return "Not found, try again";
//         case 500:
//           return "Server error, try later";
//         case 503:
//           return "Service unavailable, try later";
//         default:
//           return "Something went wrong";
//       }
//     }
//     return "Network error, check connection";
//   }
// }
import 'package:attandenceapp/networking/api_client.dart';
import 'package:attandenceapp/networking/dio_interceptor.dart';
import 'package:attandenceapp/routes/appPages.dart';
import 'package:attandenceapp/utils/functions.dart';
import 'package:attandenceapp/utils/user_preferences.dart';
import 'package:attandenceapp/widgets/mySnackbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  TextEditingController userIdController = TextEditingController(text:'subhash.inurum@gmail.com');
  TextEditingController passwordController = TextEditingController(text:'bZEcDJ8F');
  var showLoader = false.obs;
  var showPassword = false.obs;
  var rememberMe = false.obs;
  var isEmailValid = false.obs;
  var emailError = RxString('');
  var passwordError = RxString('');

  // Regular expression for email validation
  final RegExp _emailRegExp = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  bool isValidEmail(String email) {
    return _emailRegExp.hasMatch(email);
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    await loadRememberedUser();
  }

  Future<void> loadRememberedUser() async {
    bool isRemembered = await UserPref().getRememberMe();
    rememberMe.value = isRemembered;

    if (isRemembered) {
      userIdController.text = await UserPref().getUserEmail();
      passwordController.text = await UserPref().getUserPass();
    }
  }

  Future<void> verifyAndLogin() async {
    if (userIdController.text.isEmpty) {
      showSnackbar("Email Required", "Field can't be empty");
    } else if (!isValidEmail(userIdController.text)) {
      showSnackbar("Invalid Email", "Enter valid email");
    } else if (passwordController.text.isEmpty) {
      showSnackbar("Password Required", "Field can't be empty");
    } else if (passwordController.text.length < 5) {
      showSnackbar("Invalid password", "Minimum password length is 8 characters");
    } else {
      bool hasConnection = await MyFunctions.isConnected();
      if (!hasConnection) {
        showSnackbar("No Internet", "Check your connection and try again");
      } else {
        login(userIdController.text, passwordController.text);
      }
    }
  }

  Future<void> login(userId, password) async {
    var apiClient = ApiClient();
    Map<String, dynamic> requestBody = {
      "email": userId,
      "password": password,
    };
    try {
      showLoader.value = true;
      var response = await apiClient.userLogin(requestBody);
      if (response.success == true) {
        print("Login Successful: ${response.message}");
        showLoader.value = false;

        await UserPref().setToken(response.data!.token!);
        await UserPref().saveUserId(response.data!.userId!.toString());

        if (rememberMe.value) {
          await UserPref().setRememberMe(true);
          await UserPref().setUserEmail(userId);
          await UserPref().setUserPass(password);
        } else {
          await UserPref().setUserEmail("");
          await UserPref().setUserPass("");
          await UserPref().setRememberMe(false);
        }
        Get.offAllNamed(Routes.BOTTOMNAVIGATION, arguments: "");
      } else {
        showLoader.value = false;
        print("API Response Error: ${response.message}");
        showSnackbar('Login Failed', response.message ?? 'Something went wrong');
      }
    } on DioException catch (error) {
      DioInterceptor.handleApiError(error);
    } finally {
      showLoader.value = false;
    }
  }

  void changeShowPasswordStatus() {
    showPassword.value = !showPassword.value;
  }

  Future<void> saveUserCredentials() async {
    await UserPref().setUserEmail(userIdController.text);
    await UserPref().setUserPass(passwordController.text);
  }

  Future<void> getUserCredentials() async {
    userIdController.text = await UserPref().getUserEmail();
    passwordController.text = await UserPref().getUserPass();
    isEmailValid.value = isValidEmail(userIdController.text);
  }

  // Future<void> getRememberButtonValue() async {
  //   rememberMe.value = await UserPref().getRememberMe();
  // }

  Future<void> saveUserDetails(userID, token) async {
    await UserPref().saveUserId(userID);
    await UserPref().setToken(token);
  }
}
