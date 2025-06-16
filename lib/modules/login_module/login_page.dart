import 'package:attandenceapp/appTheme/appTextTheme.dart';
import 'package:attandenceapp/modules/login_module/login_controller.dart';
import 'package:attandenceapp/utils/appextensions.dart';
import 'package:attandenceapp/widgets/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../appTheme/appColors.dart';
import '../../routes/appPages.dart';

class Login extends GetView<LoginController> {
  Login({super.key});

  @override
  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      color: scaffoldColor,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(color: boxShadowColor, blurRadius: 1)
                      ]),
                  child: Image.asset(
                    "assets/images/loginPageImage.jpg",
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 40,
                ),
                Text("Login",
                    style: largeTextBold.copyWith(
                        color: themeColor,
                        fontSize: MediaQuery.of(context).size.height / 30)),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 40,
                ),
                TextField(
                  controller: controller.userIdController,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    border: InputBorder.none,
                    hintText: "Username",
                    hintStyle: TextStyle(color: boxShadowColor),
                    prefixIconConstraints:
                        BoxConstraints(minWidth: 20, maxWidth: 50),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 15, right: 5.0),
                      // Adjust space between icon and text
                      child: Icon(
                        Icons.account_circle_outlined,
                        color: boxShadowColor,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: boxShadowColor,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: themeColor,
                        width: 1,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 40,
                ),
                Obx(
                  () => TextField(
                    controller: controller.passwordController,
                    obscureText: controller.showPassword.value,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      border: InputBorder.none,
                      hintText: "Password",
                      hintStyle: TextStyle(color: boxShadowColor),
                      prefixIconConstraints:
                          BoxConstraints(minWidth: 20, maxWidth: 50),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 15, right: 5.0),
                        // Adjust space between icon and text
                        child: Icon(
                          Icons.lock_outline,
                          color: boxShadowColor,
                        ),
                      ),
                      suffixIcon: IconButton(
                        icon: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10.0),
                          child: Icon(
                            controller.showPassword.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: boxShadowColor,
                          ),
                        ),
                        onPressed: controller.changeShowPasswordStatus,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: boxShadowColor,
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: themeColor,
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5.0, vertical: 20),
                  child: Row(
                    children: [
                      Obx(
                        () => RememberSwitch(
                          value: controller.rememberMe.value,
                          onChanged: (value) {
                            controller.rememberMe.value = value;
                          },
                        ),
                      ),
                      10.kw,
                      Text(
                        "Remember Me",
                        style: smallTextRegular.copyWith(
                            fontWeight: FontWeight.w800,
                            color: themeColor,
                            fontSize: 12),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 15,
                ),
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Obx(
                        () => ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            backgroundColor: mainButtonColor,
                          ),
                          onPressed: () async {
                            FocusScope.of(context).unfocus();
                            await controller.verifyAndLogin();
                          },
                          child: controller.showLoader.value
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: scaffoldColor,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : Text(
                                  textAlign: TextAlign.center,
                                  "Login",
                                  style: TextStyle(
                                      color: mainButtonTextColor,fontSize: 17,fontWeight: FontWeight.bold),
                                ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height / 40,
                    ),
                    InkWell(
                      onTap: () {
                        Get.toNamed(Routes.FORGET, arguments: "");
                      },
                      child: Text("Forget Password",
                          style: smallTextRegular.copyWith(
                              color: themeColor,
                              fontSize: MediaQuery.of(context).size.height / 65,
                              fontWeight: FontWeight.w700)),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
