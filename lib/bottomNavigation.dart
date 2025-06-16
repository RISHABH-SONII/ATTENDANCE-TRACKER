import 'package:attandenceapp/modules/dashboard_module/dashboard_page.dart';
import 'package:attandenceapp/modules/holiday_module/holiday_page.dart';
import 'package:attandenceapp/modules/leave_module/leave_page.dart';
import 'package:attandenceapp/modules/profile_module/profile_page.dart';
import 'package:attandenceapp/widgets/bnb_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavigation extends StatelessWidget {
   BottomNavigation({super.key});
  final NavigationController navigationController = Get.put(NavigationController());

  final List<Widget> _screens = [
    DashBoardScreen(),
    LeavePage(),
    HolidayPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Obx(() {
          return IndexedStack(index:navigationController.currentIndex.value,children: _screens,
              /*child: _screens[_currentIndex.value]*/);
        }),
        bottomNavigationBar: Obx((){
          return BottomNavigationBar(
            elevation: 10,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.white, // Color for selected item
            unselectedItemColor: Colors.white60,
            backgroundColor: Colors.blue,
            currentIndex: navigationController.currentIndex.value,
            onTap: (index){
              navigationController.currentIndex.value = index;
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "Attendance",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.event),
                label: "Leaves",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.beach_access),
                label: "Holiday",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.account_circle),
                label: "Profile",
              ),
            ],
          );
        })
    );
  }
}
