import 'package:json_annotation/json_annotation.dart';
part 'update_profile_pic.g.dart';

@JsonSerializable()
class UpdateProfilePicResponse {
  bool? status;
  String? message;
  UpdateResponseData? updateResponseData;

  UpdateProfilePicResponse({this.status, this.message, this.updateResponseData});

  factory UpdateProfilePicResponse.fromJson(Map<String, dynamic> json) => _$UpdateProfilePicResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfilePicResponseToJson(this);
}

@JsonSerializable()
class UpdateResponseData {
  String? imageUrl;

  UpdateResponseData({this.imageUrl});

  factory UpdateResponseData.fromJson(Map<String, dynamic> json) => _$UpdateResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateResponseDataToJson(this);
}