import 'package:attandenceapp/data/attendance_response.dart';
import 'package:attandenceapp/data/check_in_response.dart';
import 'package:attandenceapp/data/forget_response.dart';
import 'package:attandenceapp/data/get_check_in_response.dart';
import 'package:attandenceapp/data/holiday_response.dart';
import 'package:attandenceapp/data/leave_list_response.dart';
import 'package:attandenceapp/data/leave_response.dart';
import 'package:attandenceapp/data/leave_type_response.dart';
import 'package:attandenceapp/data/login_response.dart';
import 'package:attandenceapp/data/update_profile_pic.dart';
import 'package:attandenceapp/data/user_data_response.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:retrofit/retrofit.dart';

import '../data/get_data_by_date_response.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: 'https://attendance.inurum.com/api/')
abstract class ApiClient {
  factory ApiClient() {
    Dio dio = Dio(BaseOptions(
      contentType: "application/json",
      receiveTimeout: const Duration(milliseconds: 30000),
      connectTimeout: const Duration(milliseconds: 30000),
    ));

    dio.interceptors.add(PrettyDioLogger(requestBody: true, requestHeader: true, responseBody: true, responseHeader: true));
    return _ApiClient(dio);
  }

  @GET("holiday")
  Future<HolidayResponse> holidayList();

  @POST("leave")
  Future<LeaveResponse> applyLeave(@Body() Map<String, dynamic> request);

  @GET("leave/leave/type")
  Future<LeaveTypeResponse> leaveType();

  @GET('leave/{userId}')
  Future<LeaveListResponse> getLeaveList(@Path('userId') String userId);

  @GET("attendance")
  Future<AttendanceResponse> attendanceData(
    @Query('userId') String? userId,
    @Query('date') String? date,
  );

  @POST("auth/login")
  Future<LoginResponse> userLogin(
    @Body() Map<String, dynamic> requestBody,
  );

  @POST("users/forget_passwrd")
  Future<ForgetResponse> forgetPassword(
    @Body() Map<String, dynamic> requestBody,
  );

  // @GET("users/{Id}")
  // Future<UserDataResponse> userData(
  //   @Path('Id') String? userId,
  // );
  @GET('users/{Id}')
  Future<UserDataResponse> userData(
    @Path('Id') String? userId,
    @Header('Authorization') String token, // ✅ Add token here
  );

  @POST("users/edit_profile_picture/{Id}")
  @MultiPart()
  Future<UpdateProfilePicResponse> updateProfilePic(@Path('Id') String userId, @Part(name: "image") Map<String, dynamic> file);

  @POST("attendance/check-in")
  Future<CheckInResponse> checkInApi(
    @Body() Map<String, dynamic> bodyData,
  );

  @GET("attendance")
  Future<GetCheckInResponse> getCheckInApi(
    @Query("userId") String userId,
    @Query("date") String date,
  );
  @GET("attendance/getattendanceListByDate")
  Future<GetDataByDateResponse> getDataByDate(
    @Query("userId") String userId,
    @Query("startdate") String startdate,
    @Query("enddate") String enddate,
  );
}
