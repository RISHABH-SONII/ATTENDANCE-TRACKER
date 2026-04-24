import 'package:attandenceapp/appTheme/appColors.dart';
import 'package:attandenceapp/appTheme/appTextTheme.dart';
import 'package:attandenceapp/modules/dashboard_module/dashboard_controller.dart';
import 'package:attandenceapp/routes/appPages.dart';
import 'package:attandenceapp/utils/appextensions.dart';
import 'package:attandenceapp/widgets/activityChip.dart';
import 'package:attandenceapp/widgets/customCalender.dart';
import 'package:attandenceapp/widgets/squareCards.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DashBoardScreen extends GetView<DashBoardController> {
  DashBoardScreen({super.key});

  @override
  final DashBoardController controller = Get.put(DashBoardController());

  @override
  Widget build(BuildContext context) {
    var mediaHeight = MediaQuery.of(context).size.height;
    var mediaWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
          body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        color: boxShadowColor,
                        blurRadius: 2.5,
                        offset: Offset(0, 1))
                  ],
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30)),
                  color: themeColor,
                ),
                padding: EdgeInsets.symmetric(
                    horizontal: mediaWidth / 50, vertical: mediaWidth / 50),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: Color(0xffD3D3D3), width: 2),
                      ),
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: (controller.myService.userDetails.value.data
                                      ?.userProfileImg !=
                                  null)
                              ? Image.network(
                                  controller.myService.userDetails.value.data!
                                      .userProfileImg!,
                                  height: mediaHeight / 20,
                                  width: mediaWidth / 9,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      "assets/images/person.jpg",
                                      height: mediaHeight / 20,
                                      width: mediaWidth / 9,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                )
                              : Image.asset(
                                  "assets/images/person.jpg",
                                  height: mediaHeight / 20,
                                  width: mediaWidth / 9,
                                  fit: BoxFit.cover,
                                )),
                    ),
                    7.kw,
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          (controller.myService.userDetails.value.data
                                          ?.firstName !=
                                      null ||
                                  controller.myService.userDetails.value.data
                                          ?.lastName !=
                                      null)
                              ? "${controller.myService.userDetails.value.data!.firstName.toString()} ${controller.myService.userDetails.value.data!.lastName.toString()}"
                              : "N/A",
                          style: mediumTextBold,
                        ),
                        Text(
                          "App Developer",
                          style: smallTextRegular,
                        ),
                      ],
                    ),
                    Spacer(),
                    Obx(
                      () {
                        print("controllerselectedDay${controller.selectedDay}");
                        String formattedSelectedDay = DateFormat('yyyy-MM-dd')
                            .format(controller.selectedDay.value);
                        String currentDatee =
                            DateFormat('yyyy-MM-dd').format(DateTime.now());
                        return formattedSelectedDay == currentDatee
                            ? InkWell(
                                onTap: () async {
                                  // Toggle the button action and call the check-in/check-out API
                                  controller.checkBtn.value =
                                      !controller.checkBtn.value;
                                  controller.checkInApi();
                                },
                                child: Padding(
                                  padding:
                                      EdgeInsets.only(right: mediaWidth / 97),
                                  child: Container(
                                    height: mediaHeight / 25,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: mediaHeight / 95,
                                      vertical: 0,
                                    ),
                                    decoration: BoxDecoration(
                                      // Set color based on checkBtn value (odd/even attendance log length)
                                      color: controller.checkBtn.value
                                          ? Colors.green
                                          : Colors.red,
                                      // Green for Check-In, Red for Check-Out
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                            color: scaffoldColor,
                                            blurRadius: 2,
                                            offset: Offset(0.5, 0.5)),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: mediaWidth / 90),
                                          child: Icon(
                                            Icons.access_time,
                                            color: scaffoldColor,
                                            size: mediaWidth /
                                                20, // Responsive icon size
                                          ),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(
                                              right: mediaWidth / 99),
                                          height: mediaHeight / 55,
                                          width: mediaWidth / 110,
                                          child: VerticalDivider(
                                            color: scaffoldColor.withAlpha(200),
                                            width: 0.7,
                                            thickness: mediaWidth / 350,
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              left: mediaWidth / 180),
                                          child: Text(
                                            controller.checkBtn.value
                                                ? 'Check-In'
                                                : 'Check-Out',
                                            // Green for Check-In, Red for Check-Out
                                            style: smallTextRegular.copyWith(
                                              fontSize: mediaWidth / 35,
                                              fontWeight: FontWeight.w900,
                                              color: scaffoldColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            : SizedBox.shrink();
                      },
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            CustomCalender(
              selectedDay: controller.selectedDay,
              focusedDay: controller.focusedDay,
              onDateSelected: (selectedDate) {
                controller.getCheckInStatusApi(
                  DateFormat('yyyy-MM-dd').format(selectedDate),
                );
              },
            ),
            SizedBox(
              height: 5,
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Today Attendance",
                    style: mediumTextBold.copyWith(color: cardBodyTextColor),
                  ),
                  10.kh,
                  Obx(
                    () => controller.myService.showLoader.value
                        ? Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 5,
                              color: themeColor,
                            ),
                          )
                        : GridView(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, // Two items per row
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio:
                                  1.6, // Adjust this based on your UI
                            ),
                            children: [
                              Obx(
                                () => SquareCards(
                                  cardIcon: Icons.arrow_forward,
                                  cardTitle: "Check In",
                                  cardBody: (controller.checkInData.value
                                              .check_in_time !=
                                          null)
                                      ? controller
                                          .checkInData.value.check_in_time
                                          .toFormattedDateTime()
                                          .toString()
                                      : "N/A",
                                  cardDescription: "On Time",
                                ),
                              ),
                              Obx(() => SquareCards(
                                    cardIcon: Icons.arrow_back,
                                    cardTitle: "Check Out",
                                    cardBody: (controller.checkInData.value
                                                .check_out_time !=
                                            null)
                                        ? controller
                                            .checkInData.value.check_out_time
                                            .toFormattedDateTime()
                                            .toString()
                                        : "N/A",
                                    cardDescription: "Go Home",
                                  )),
                              Obx(
                                () => SquareCards(
                                  cardIcon: Icons.coffee,
                                  cardTitle: "Break Time",
                                  cardBody: (controller
                                              .checkInData.value.break_time !=
                                          null)
                                      ? "${controller.checkInData.value.break_time} min"
                                      : "N/A",
                                  cardDescription: "Avg Time 30 min",
                                ),
                              ),
                              Obx(
                                () => SquareCards(
                                  cardIcon: Icons.watch_later,
                                  cardTitle: "Working Hours",
                                  cardBody: (controller.checkInData.value
                                              .total_working_hours !=
                                          null)
                                      ? "${(controller.checkInData.value.total_working_hours! / 60).toInt()} Hours"
                                      : "N/A",
                                  cardDescription: "Working Hours",
                                ),
                              ),
                            ],
                          ),
                  ),
                  20.kh,



                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Your Activity",
                        style:
                            mediumTextBold.copyWith(color: cardBodyTextColor),
                      ),
                      Text(
                        "View All",
                        style: mediumTextBold.copyWith(color: themeColor),
                      )
                    ],
                  ),
                  10.kh,
                  ActivityChip(),
                  10.kh,
                  ActivityChip(),
                  10.kh,
                  ActivityChip(),
                  10.kh,
                  ActivityChip(),
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
