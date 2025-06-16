import 'package:json_annotation/json_annotation.dart';
part 'leave_response.g.dart';

@JsonSerializable()
class LeaveResponse {
  bool? status;
  String? message;
  LeaveData? data;

  LeaveResponse({this.status, this.message, this.data});

  factory LeaveResponse.fromJson(Map<String, dynamic> json) =>
      _$LeaveResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveResponseToJson(this);
}

@JsonSerializable()
class LeaveData {
  int? fieldCount;
  int? affectedRows;
  int? insertId;
  String? info;
  int? serverStatus;
  int? warningStatus;
  int? changedRows;

  LeaveData(
      {this.fieldCount,
      this.affectedRows,
      this.insertId,
      this.info,
      this.serverStatus,
      this.warningStatus,
      this.changedRows});

  factory LeaveData.fromJson(Map<String, dynamic> json) =>
      _$LeaveDataFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveDataToJson(this);
}
