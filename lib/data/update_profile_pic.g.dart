// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_profile_pic.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateProfilePicResponse _$UpdateProfilePicResponseFromJson(
        Map<String, dynamic> json) =>
    UpdateProfilePicResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      updateResponseData: json['updateResponseData'] == null
          ? null
          : UpdateResponseData.fromJson(
              json['updateResponseData'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UpdateProfilePicResponseToJson(
        UpdateProfilePicResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'updateResponseData': instance.updateResponseData,
    };

UpdateResponseData _$UpdateResponseDataFromJson(Map<String, dynamic> json) =>
    UpdateResponseData(
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$UpdateResponseDataToJson(UpdateResponseData instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
    };
