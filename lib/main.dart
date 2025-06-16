import 'package:attandenceapp/bottomNavigation.dart';
import 'package:attandenceapp/modules/login_module/login_page.dart';
import 'package:attandenceapp/routes/appPages.dart';
import 'package:attandenceapp/utils/myService.dart';
import 'package:attandenceapp/utils/user_preferences.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<bool> _shouldAutoLogin() async {
    String? token = await UserPref().getToken();
    bool rememberMe = await UserPref().getRememberMe();
    return rememberMe && (token?.isNotEmpty ?? false);
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        scaffoldBackgroundColor: Color(0xffFFFFFF),
      ),
      debugShowCheckedModeBanner: false,
      home: FutureBuilder<bool>(
        future: _shouldAutoLogin(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator()); // Loading
          } else if (snapshot.hasData && snapshot.data == true) {
            return BottomNavigation(); // Auto-login user
          } else {
            return Login(); // Show login page
          }
        },
      ),
      getPages: AppPages.pages,
      initialBinding: BindingsBuilder(() {
        Get.put(MyService());
      }),
    );
  }
}
