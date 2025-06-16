// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_check_in_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetCheckInResponse _$GetCheckInResponseFromJson(Map<String, dynamic> json) =>
    GetCheckInResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetCheckInResponseToJson(GetCheckInResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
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
      first_name: json['first_name'] as String?,
      last_name: json['last_name'] as String?,
      email: json['email'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      department_id_FK: (json['department_id_FK'] as num?)?.toInt(),
      department_name: json['department_name'] as String?,
      designation_id_FK: (json['designation_id_FK'] as num?)?.toInt(),
      user_profile_img: json['user_profile_img'] as String?,
      designation_name: json['designation_name'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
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
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'email': instance.email,
      'mobileNumber': instance.mobileNumber,
      'department_id_FK': instance.department_id_FK,
      'department_name': instance.department_name,
      'designation_id_FK': instance.designation_id_FK,
      'user_profile_img': instance.user_profile_img,
      'designation_name': instance.designation_name,
    };
