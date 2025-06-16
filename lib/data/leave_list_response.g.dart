// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveListResponse _$LeaveListResponseFromJson(Map<String, dynamic> json) =>
    LeaveListResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => LeaveListData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LeaveListResponseToJson(LeaveListResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

LeaveListData _$LeaveListDataFromJson(Map<String, dynamic> json) =>
    LeaveListData(
      leave_id_PK: (json['leave_id_PK'] as num?)?.toInt(),
      user_id_FK: (json['user_id_FK'] as num?)?.toInt(),
      date: json['date'] as String?,
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      status: (json['status'] as num?)?.toInt(),
      reason: json['reason'],
      appRejByUserIdFK: json['appRejByUserIdFK'],
      appRejTimestamp: json['appRejTimestamp'],
      leaveGroupId: json['leaveGroupId'] as String?,
      leave_type_id_FK: (json['leave_type_id_FK'] as num?)?.toInt(),
      leave_name: json['leave_name'] as String?,
      first_name: json['first_name'] as String?,
      last_name: json['last_name'] as String?,
      email: json['email'] as String?,
      userProfileImg: json['userProfileImg'] as String?,
    );

Map<String, dynamic> _$LeaveListDataToJson(LeaveListData instance) =>
    <String, dynamic>{
      'leave_id_PK': instance.leave_id_PK,
      'user_id_FK': instance.user_id_FK,
      'date': instance.date,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'status': instance.status,
      'reason': instance.reason,
      'appRejByUserIdFK': instance.appRejByUserIdFK,
      'appRejTimestamp': instance.appRejTimestamp,
      'leaveGroupId': instance.leaveGroupId,
      'leave_type_id_FK': instance.leave_type_id_FK,
      'leave_name': instance.leave_name,
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'email': instance.email,
      'userProfileImg': instance.userProfileImg,
    };
