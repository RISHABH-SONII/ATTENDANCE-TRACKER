import 'package:json_annotation/json_annotation.dart';

part 'get_check_in_response.g.dart';

@JsonSerializable()
class GetCheckInResponse {
  bool? status;
  String? message;
  Data? data;
  GetCheckInResponse({this.status, this.message, this.data});
  factory GetCheckInResponse.fromJson(Map<String, dynamic> json) => _$GetCheckInResponseFromJson(json);
  Map<String, dynamic> toJson() => _$GetCheckInResponseToJson(this);
}

@JsonSerializable()
class Data {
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
  String? first_name;
  String? last_name;
  String? email;
  String? mobileNumber;
  int? department_id_FK;
  String? department_name;
  int? designation_id_FK;
  String? user_profile_img;
  String? designation_name;

  Data({this.id, this.user_id_FK, this.date, this.check_in_time, this.check_out_time, this.status, this.device_id_FK, this.total_working_hours, this.total_office_hours, this.break_time, this.attendance_logs_ids, this.first_name, this.last_name, this.email, this.mobileNumber, this.department_id_FK, this.department_name, this.designation_id_FK, this.user_profile_img, this.designation_name});
  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}
