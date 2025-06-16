import 'package:json_annotation/json_annotation.dart';

part 'get_data_by_date_response.g.dart';

@JsonSerializable()
class GetDataByDateResponse {
  bool? status;
  String? message;
  List<DateData>? data;

  GetDataByDateResponse({this.status, this.message, this.data});
  factory GetDataByDateResponse.fromJson(Map<String, dynamic> json) => _$GetDataByDateResponseFromJson(json);
  Map<String, dynamic> toJson() => _$GetDataByDateResponseToJson(this);
}

@JsonSerializable()
class DateData {
  int? user_id;
  String? first_name;
  String? last_name;
  String? email;
  String? user_profile_img;
  int? department_id;
  String? department_name;
  int? designation_id;
  dynamic? designationName;
  List<Attendance>? attendance;

  DateData({this.user_id, this.first_name, this.last_name, this.email, this.user_profile_img, this.department_id, this.department_name, this.designation_id, this.designationName, this.attendance});
  factory DateData.fromJson(Map<String, dynamic> json) => _$DateDataFromJson(json);
  Map<String, dynamic> toJson() => _$DateDataToJson(this);
}

@JsonSerializable()
class Attendance {
  int? id;
  int? user_id_FK;
  String? date;
  int? check_in_time;
  int? check_out_time;
  int? status;
  int? device_id_FK;
  int? total_working_hours;
  int? total_office_hours;
  int? break_time;
  String? attendance_logs_ids;

  Attendance({this.id, this.user_id_FK, this.date, this.check_in_time, this.check_out_time, this.status, this.device_id_FK, this.total_working_hours, this.total_office_hours, this.break_time, this.attendance_logs_ids});
  factory Attendance.fromJson(Map<String, dynamic> json) => _$AttendanceFromJson(json);
  Map<String, dynamic> toJson() => _$AttendanceToJson(this);
}
