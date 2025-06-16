// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveResponse _$LeaveResponseFromJson(Map<String, dynamic> json) =>
    LeaveResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : LeaveData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeaveResponseToJson(LeaveResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

LeaveData _$LeaveDataFromJson(Map<String, dynamic> json) => LeaveData(
      fieldCount: (json['fieldCount'] as num?)?.toInt(),
      affectedRows: (json['affectedRows'] as num?)?.toInt(),
      insertId: (json['insertId'] as num?)?.toInt(),
      info: json['info'] as String?,
      serverStatus: (json['serverStatus'] as num?)?.toInt(),
      warningStatus: (json['warningStatus'] as num?)?.toInt(),
      changedRows: (json['changedRows'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LeaveDataToJson(LeaveData instance) => <String, dynamic>{
      'fieldCount': instance.fieldCount,
      'affectedRows': instance.affectedRows,
      'insertId': instance.insertId,
      'info': instance.info,
      'serverStatus': instance.serverStatus,
      'warningStatus': instance.warningStatus,
      'changedRows': instance.changedRows,
    };
