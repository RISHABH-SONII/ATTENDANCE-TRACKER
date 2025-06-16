import 'package:attandenceapp/routes/appPages.dart';
import 'package:attandenceapp/utils/appextensions.dart';
import 'package:attandenceapp/widgets/leaveRecordCard.dart';
import 'package:attandenceapp/appTheme/appColors.dart';
import 'package:attandenceapp/appTheme/appTextTheme.dart';
import 'package:attandenceapp/widgets/leaveCards.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'leave_controller.dart';

class LeavePage extends StatefulWidget {
  const LeavePage({super.key});

  @override
  State<LeavePage> createState() => _LeavePageState();
}

class _LeavePageState extends State<LeavePage> {
  final LeaveController controller = Get.put(LeaveController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: scaffoldColor,
          automaticallyImplyLeading: false,
          title: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0),
            child: Text("All Leaves",
                style: mediumTextBold.copyWith(color: appBarTitleTextColor)),
          ),
        ),
        floatingActionButton: FloatingActionButton(
            backgroundColor: themeColor,
            child: Icon(
              Icons.add,
              color: scaffoldColor,
            ),
            onPressed: () {
              Get.toNamed(Routes.LEAVEAPPLICATIONPAGE, arguments: "");
            }),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(), // Disable GridView scroll
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.8,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10),
              children: [
                LeaveCards(
                    headerColor: leaveBalance,
                    headerTextColor: headerTextColor,
                    cardIcon: Icons.event_available,
                    cardTitle: "Leave Balance",
                    cardBody: "20"),
                LeaveCards(
                    headerColor: leaveApproved,
                    headerTextColor: headerTextColor,
                    cardIcon: Icons.event_available,
                    cardTitle: "Leave Approved",
                    cardBody: "2"),
                LeaveCards(
                    headerColor: leavePending,
                    headerTextColor: headerTextColor,
                    cardIcon: Icons.event_available,
                    cardTitle: "Leave Pending",
                    cardBody: "4"),
                LeaveCards(
                    headerColor: leaveCancelled,
                    headerTextColor: headerTextColor,
                    cardIcon: Icons.event_available,
                    cardTitle: "Leave Cancelled",
                    cardBody: "10"),
              ],
            ),
            25.kh,
            Text(
              "Leave Record",
              style: mediumTextBold.copyWith(color: cardBodyTextColor),
            ),
            10.kh,
            Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              } else if (controller.leaveListData.isEmpty) {
                // Show empty message when list is empty
                return Center(
                  child: Text(
                    "No leave records available",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              } else {
                // Show list when data is available
                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(), // Disable ListView scroll
                  itemCount: controller.leaveListData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: LeaveRecordCard(
                        dateRange: _formatDate(controller.leaveListData[index].date.toString()),
                        status: _getLeaveStatus(controller.leaveListData[index].status),
                        applyDays: "",
                        leaveBalance: controller.leaveListData[index].leave_name.toString(),
                        approvedBy:"",
                      ),
                    );
                  },
                );

            }
            }),

          ],
        ),
      ),
    );
  }
  String _formatDate(String dateString) {
    try {
      DateTime parsedDate = DateTime.parse(dateString);
      return DateFormat('MMMM dd, yyyy').format(parsedDate);
    } catch (e) {
      return dateString; // Return original date if parsing fails
    }
  }
  String _getLeaveStatus(dynamic status) {
    if (status == 1 || status.toString() == "1") {
      return "Approved";
    } else if (status == 2 || status.toString() == "2") {
      return "Rejected";
    } else {
      return "Not Approved";
    }
  }

}

