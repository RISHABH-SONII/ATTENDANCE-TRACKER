/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomCalender extends StatelessWidget {
  final Rx<DateTime> selectedDay;
  final Rx<DateTime> focusedDay;

  const CustomCalender({super.key, required this.selectedDay, required this.focusedDay});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TableCalendar(
        headerVisible: false,
        firstDay: DateTime.utc(2020, 01, 01),
        lastDay: DateTime.utc(2025, 12, 31),
        focusedDay: focusedDay.value,
        selectedDayPredicate: (day) {
          print("selectedday---${selectedDay}");
          return isSameDay(selectedDay.value, day);
        },
        onDaySelected: (selectedDay, focusedDay) {
          if (!selectedDay.isAfter(DateTime.now())) {
            this.selectedDay.value = selectedDay;
            this.focusedDay.value = focusedDay; // Update the focused day
          }
        },
        onPageChanged: (focusedDay) {
          print("focusedday---${focusedDay}");
          this.focusedDay.value = focusedDay;
        },
        availableCalendarFormats: const {
          CalendarFormat.week: 'Week', // Only show the Week format
        },
        calendarFormat: CalendarFormat.week,
        startingDayOfWeek: StartingDayOfWeek.monday,
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle, // Ensure it's always a circle
          ),
          selectedDecoration: BoxDecoration(
            color: Colors.orange,
            shape: BoxShape.circle, // Keep it consistent
          ),
        ),
        headerStyle: HeaderStyle(
          titleTextStyle: TextStyle(color: Colors.blue, fontSize: 18),
          formatButtonVisible: false, // Hide the format button (month, year, etc.)
        ),
      ),
    );
  }
}
*/

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:table_calendar/table_calendar.dart';
//
// class CustomCalender extends StatelessWidget {
//   final Rx<DateTime> selectedDay;
//   final Rx<DateTime> focusedDay;
//
//   // Initializing selectedDay to current date if not passed
//   CustomCalender({super.key, required this.selectedDay, required this.focusedDay});
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => TableCalendar(
//         headerVisible: false,
//         firstDay: DateTime.utc(2020, 01, 01),
//         lastDay: DateTime.utc(2025, 12, 31),
//         focusedDay: focusedDay.value,
//         selectedDayPredicate: (day) {
//           print("selectedday---${selectedDay.value}");
//           return isSameDay(selectedDay.value, day);
//         },
//         onDaySelected: (selectedDay, focusedDay) {
//           // Check if the selected day is before today
//           if (!selectedDay.isAfter(DateTime.now())) {
//             this.selectedDay.value = selectedDay;
//             this.focusedDay.value = focusedDay; // Update the focused day
//             print("Focused Day after selecting: ${focusedDay}");
//           }
//         },
//         onPageChanged: (focusedDay) {
//           // Print the focused day when the calendar page changes
//           print("focusedday---${focusedDay}");
//           // Only update focusedDay if it's in the past
//           if (!focusedDay.isAfter(DateTime.now())) {
//             this.focusedDay.value = focusedDay;
//           }
//         },
//         availableCalendarFormats: const {
//           CalendarFormat.week: 'Week', // Only show the Week format
//         },
//         calendarFormat: CalendarFormat.week,
//         startingDayOfWeek: StartingDayOfWeek.monday,
//         calendarStyle: CalendarStyle(
//           todayDecoration: BoxDecoration(
//             color: Colors.blue,
//             shape: BoxShape.circle, // Ensure it's always a circle
//           ),
//           selectedDecoration: BoxDecoration(
//             color: Colors.orange,
//             shape: BoxShape.circle, // Keep it consistent
//           ),
//         ),
//         headerStyle: HeaderStyle(
//           titleTextStyle: TextStyle(color: Colors.blue, fontSize: 18),
//           formatButtonVisible: false, // Hide the format button (month, year, etc.)
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomCalender extends StatelessWidget {
  final Rx<DateTime> selectedDay;
  final Rx<DateTime> focusedDay;
  final Function(DateTime)? onDateSelected; // ✅ Add this parameter

  // Updated Constructor with onDateSelected
  CustomCalender({
    super.key,
    required this.selectedDay,
    required this.focusedDay,
    this.onDateSelected, // ✅ Make this optional
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => TableCalendar(
        headerVisible: false,
        firstDay: DateTime.utc(2020, 01, 01),
        lastDay: DateTime.utc(2025, 12, 31),
        focusedDay: focusedDay.value,
        selectedDayPredicate: (day) {
          print("selectedday---${selectedDay.value}");
          return isSameDay(selectedDay.value, day);
        },
        onDaySelected: (selectedDay, focusedDay) {
          if (!selectedDay.isAfter(DateTime.now())) {
            this.selectedDay.value = selectedDay;
            this.focusedDay.value = focusedDay;

            print("Focused Day after selecting: ${focusedDay}");

            // ✅ Call API when a date is selected if onDateSelected is provided
            if (onDateSelected != null) {
              onDateSelected!(selectedDay);
            }
          }
        },
        onPageChanged: (focusedDay) {
          if (!focusedDay.isAfter(DateTime.now())) {
            this.focusedDay.value = focusedDay;
          }
        },
        availableCalendarFormats: const {
          CalendarFormat.week: 'Week',
        },
        calendarFormat: CalendarFormat.week,
        startingDayOfWeek: StartingDayOfWeek.monday,
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Colors.orange,
            shape: BoxShape.circle,
          ),
        ),
        headerStyle: HeaderStyle(
          titleTextStyle: TextStyle(color: Colors.blue, fontSize: 18),
          formatButtonVisible: false,
        ),
      ),
    );
  }
}
