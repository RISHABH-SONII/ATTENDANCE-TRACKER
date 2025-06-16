// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_type_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveTypeResponse _$LeaveTypeResponseFromJson(Map<String, dynamic> json) =>
    LeaveTypeResponse(
      status: json['status'] as bool?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => LeaveTypeData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LeaveTypeResponseToJson(LeaveTypeResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

LeaveTypeData _$LeaveTypeDataFromJson(Map<String, dynamic> json) =>
    LeaveTypeData(
      leave_type_id_PK: (json['leave_type_id_PK'] as num?)?.toInt(),
      name: json['name'] as String?,
      type: json['type'],
    );

Map<String, dynamic> _$LeaveTypeDataToJson(LeaveTypeData instance) =>
    <String, dynamic>{
      'leave_type_id_PK': instance.leave_type_id_PK,
      'name': instance.name,
      'type': instance.type,
    };
