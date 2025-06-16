import 'package:attandenceapp/bottomNavigation.dart';
import 'package:attandenceapp/modules/dashboard_module/dashboard_bindings.dart';
import 'package:attandenceapp/modules/dashboard_module/dashboard_page.dart';
import 'package:attandenceapp/modules/edit_profile_module/edit_profile.dart';
import 'package:attandenceapp/modules/forget_module/forget_bindings.dart';
import 'package:attandenceapp/modules/forget_module/forget_page.dart';
import 'package:attandenceapp/modules/holiday_module/holiday_bindings.dart';
import 'package:attandenceapp/modules/holiday_module/holiday_page.dart';
import 'package:attandenceapp/modules/leave_application_module/leave_application_binding.dart';
import 'package:attandenceapp/modules/leave_application_module/leave_application_page.dart';
import 'package:attandenceapp/modules/leave_module/leave_bindings.dart';
import 'package:attandenceapp/modules/leave_module/leave_page.dart';
import 'package:attandenceapp/modules/login_module/login_bindings.dart';
import 'package:attandenceapp/modules/login_module/login_page.dart';
import 'package:attandenceapp/modules/profile_module/profile_bindings.dart';
import 'package:attandenceapp/modules/profile_module/profile_page.dart';
import 'package:attandenceapp/modules/reset_password_module/reset_password_bindings.dart';
import 'package:attandenceapp/modules/reset_password_module/reset_password_page.dart';
import 'package:get/get.dart';

part './appRoutes.dart';

abstract class AppPages {
  static final pages = [
    GetPage(
      name: Routes.DASHBOARDPAGE,
      page: () => DashBoardScreen(),
      binding: DashboardBindings(),
    ),
    GetPage(
      name: Routes.HOLIDAYPAGE,
      page: () => HolidayPage(),
      binding: HolidayBindings(),
    ),
    GetPage(
      name: Routes.LEAVEPAGE,
      page: () => LeavePage(),
      binding: LeaveBindings(),
    ),
    GetPage(
      name: Routes.LEAVEAPPLICATIONPAGE,
      page: () => LeaveApplication(),
      binding: LeaveApplicationBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => Login(),
      binding: LoginBindings(),
    ),
    GetPage(
      name: Routes.FORGET,
      page: () => ForgetPage(),
      binding: ForgetBindings(),
    ),
    GetPage(
      name:Routes.RESET,
      page: () => ResetPasswordPage(),
      binding: ResetPasswordBindings(),
    ),
    GetPage(
      name: Routes.BOTTOMNAVIGATION,
      page: () => BottomNavigation(),
    ),
    GetPage(
      name: Routes.PROFILEPAGE,
      page: () => ProfilePage(),
      binding: ProfileBindings(),
    ),
    // GetPage(
    //   name: Routes.EDITPROFILE,
    //   page: () => EditProfile(),
    //   binding: ProfileBindings(),
    // ),
  ];
}
