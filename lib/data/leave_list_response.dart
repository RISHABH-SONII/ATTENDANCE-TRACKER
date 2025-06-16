
import 'package:json_annotation/json_annotation.dart';
part 'leave_list_response.g.dart';
@JsonSerializable()
class LeaveListResponse {
  bool? status;
  String? message;
  List<LeaveListData>? data;

  LeaveListResponse({this.status, this.message, this.data});

  factory LeaveListResponse.fromJson(Map<String, dynamic> json) => _$LeaveListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveListResponseToJson(this);
}
@JsonSerializable()

class LeaveListData {
  int? leave_id_PK;
  int? user_id_FK;
  String? date;
  dynamic? createdAt;
  dynamic? updatedAt;
  int? status;
  dynamic? reason;
  dynamic? appRejByUserIdFK;
  dynamic? appRejTimestamp;
  String? leaveGroupId;
  int? leave_type_id_FK;
  String? leave_name;
  String? first_name;
  String? last_name;
  String? email;
  String? userProfileImg;

  LeaveListData(
      {this.leave_id_PK,
        this.user_id_FK,
        this.date,
        this.createdAt,
        this.updatedAt,
        this.status,
        this.reason,
        this.appRejByUserIdFK,
        this.appRejTimestamp,
        this.leaveGroupId,
        this.leave_type_id_FK,
        this.leave_name,
        this.first_name,
        this.last_name,
        this.email,
        this.userProfileImg});

  factory LeaveListData.fromJson(Map<String, dynamic> json) => _$LeaveListDataFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveListDataToJson(this);
}
