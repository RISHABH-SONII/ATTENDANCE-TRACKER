// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_data_by_date_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetDataByDateResponse _$GetDataByDateResponseFromJson(
        Map<String, dynamic> json) =>
    GetDataByDateResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DateData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetDataByDateResponseToJson(
        GetDataByDateResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DateData _$DateDataFromJson(Map<String, dynamic> json) => DateData(
      user_id: (json['user_id'] as num?)?.toInt(),
      first_name: json['first_name'] as String?,
      last_name: json['last_name'] as String?,
      email: json['email'] as String?,
      user_profile_img: json['user_profile_img'] as String?,
      department_id: (json['department_id'] as num?)?.toInt(),
      department_name: json['department_name'] as String?,
      designation_id: (json['designation_id'] as num?)?.toInt(),
      designationName: json['designationName'],
      attendance: (json['attendance'] as List<dynamic>?)
          ?.map((e) => Attendance.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DateDataToJson(DateData instance) => <String, dynamic>{
      'user_id': instance.user_id,
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'email': instance.email,
      'user_profile_img': instance.user_profile_img,
      'department_id': instance.department_id,
      'department_name': instance.department_name,
      'designation_id': instance.designation_id,
      'designationName': instance.designationName,
      'attendance': instance.attendance,
    };

Attendance _$AttendanceFromJson(Map<String, dynamic> json) => Attendance(
      id: (json['id'] as num?)?.toInt(),
      user_id_FK: (json['user_id_FK'] as num?)?.toInt(),
      date: json['date'] as String?,
      check_in_time: (json['check_in_time'] as num?)?.toInt(),
      check_out_time: (json['check_out_time'] as num?)?.toInt(),
      status: (json['status'] as num?)?.toInt(),
      device_id_FK: (json['device_id_FK'] as num?)?.toInt(),
      total_working_hours: (json['total_working_hours'] as num?)?.toInt(),
      total_office_hours: (json['total_office_hours'] as num?)?.toInt(),
      break_time: (json['break_time'] as num?)?.toInt(),
      attendance_logs_ids: json['attendance_logs_ids'] as String?,
    );

Map<String, dynamic> _$AttendanceToJson(Attendance instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id_FK': instance.user_id_FK,
      'date': instance.date,
      'check_in_time': instance.check_in_time,
      'check_out_time': instance.check_out_time,
      'status': instance.status,
      'device_id_FK': instance.device_id_FK,
      'total_working_hours': instance.total_working_hours,
      'total_office_hours': instance.total_office_hours,
      'break_time': instance.break_time,
      'attendance_logs_ids': instance.attendance_logs_ids,
    };
