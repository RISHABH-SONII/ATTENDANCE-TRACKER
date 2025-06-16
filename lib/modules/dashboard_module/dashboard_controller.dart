import 'package:attandenceapp/data/get_check_in_response.dart';
import 'package:attandenceapp/data/user_data_response.dart';
import 'package:attandenceapp/networking/api_client.dart';
import 'package:attandenceapp/routes/appPages.dart';
import 'package:attandenceapp/utils/appextensions.dart';
import 'package:attandenceapp/utils/functions.dart';
import 'package:attandenceapp/utils/myService.dart';
import 'package:attandenceapp/utils/user_preferences.dart';
import 'package:attandenceapp/widgets/mySnackbar.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../data/get_data_by_date_response.dart';

class DashBoardController extends GetxController {
  final myService = Get.find<MyService>();
  Rx<DateTime> selectedDay = DateTime.now().obs;

  Rx<DateTime> focusedDay = DateTime.now().obs;
  var showLoader = false.obs;
  Rx<UserDataResponse> userDetails = UserDataResponse().obs;
  Rx<Data> checkInData = Data().obs;
  RxList<DateData> byDateWiseData = <DateData>[].obs;
  RxList<Attendance> dateWiseAttendance = <Attendance>[].obs;

  late String userId;
  String currentDate = DateTime.now().toIso8601String().toCustomDate(true);
  RxBool checkBtn = true.obs;

  // List to store parsed attendance logs
  RxList<int> attendanceLogs = <int>[].obs;
  @override
  Future<void> onInit() async {
    super.onInit();
    bool? isAttendanceOdd = await UserPref().getSavedAttendanceState();

    // If attendance length is odd, set button to Check-Out (Red), otherwise Check-In (Green)
    checkBtn.value = !isAttendanceOdd;

    fetchDashboardData();
  }

  Future<void> fetchDashboardData() async {
    String currentDatee = DateFormat('yyyy-MM-dd').format(DateTime.now());

    bool hasConnection = await MyFunctions.isConnected();
    if (!hasConnection) {
      showSnackbar("No Internet", "Check your connection and try again");
      return;
    }
    userId = await UserPref().getUserID();
    if (userId.isEmpty) {
      await UserPref().deleteUserDetails();
      Get.offAllNamed(Routes.LOGIN);
      return;
    }

    await getCheckInStatusApi(currentDatee);
    await myService.getUserDetails(userId);
  }

  void checkInApi() async {
    showLoader.value = true;
    final client = ApiClient();
    String? userId = await UserPref().getUserID();
    Map<String, dynamic> data = {"user_id_FK": userId.toString()};

    await client.checkInApi(data).then((value) async {
      showLoader.value = false;
      if (value.status == true) {
        String currentDatee = DateFormat('yyyy-MM-dd').format(DateTime.now());

        getCheckInStatusApi(currentDatee);
      } else {
        print("API response: ${value.message}");
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      if (error is DioException) {
        var err = error as DioException;
        print('Error value: - ${err.message}');
      }
    });
  }

  Future<void> getCheckInStatusApi(String selectedDate) async {
    var client = ApiClient();
    String? userId = await UserPref().getUserID();

    String currentDatee = DateFormat('yyyy-MM-dd').format(DateTime.now());
    showLoader.value = true;

    await client.getCheckInApi(userId.toString(), selectedDate).then((value) {
      if (value.status == true) {
        checkInData.value = value.data!;
        updateAttendanceLogs(checkInData.value.attendance_logs_ids ?? "");
      }
      showLoader.value = false;
    }).onError((error, stackTrace) {
      print("Error: $error");
      showLoader.value = false;
    });
  }

  void updateAttendanceLogs(String logs) async {
    List<String> logList = logs.split(',');
    attendanceLogs.value = logList.map((log) => int.parse(log)).toList();
    print("0099887---${attendanceLogs.length}");
    // Update the checkBtn state based on the attendance log length
    bool isOdd = attendanceLogs.length % 2 != 0;
    checkBtn.value = !isOdd;

    // Save the updated attendance state to shared preferences
    await UserPref().saveAttendanceState(isOdd); // Save whether the length is odd or even
  }

  Future<void> getDataByDateApi() async {
    var client = ApiClient();
    String? userId = await UserPref().getUserID();

    String currentDatee = DateFormat('yyyy-MM-dd').format(DateTime.now());
    showLoader.value = true;

    await client.getDataByDate(userId.toString(), selectedDay.toString(), selectedDay.toString()).then((value) {
      if (value.status == true) {
        byDateWiseData.value = value.data!;
        updateAttendanceLogs(checkInData.value.attendance_logs_ids ?? "");
      }
      showLoader.value = false;
    }).onError((error, stackTrace) {
      print("Error: $error");
      showLoader.value = false;
    });
  }
}
