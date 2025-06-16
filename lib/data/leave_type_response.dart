import 'package:json_annotation/json_annotation.dart';
part 'leave_type_response.g.dart';
@JsonSerializable()

class LeaveTypeResponse {
  bool? status;
  List<LeaveTypeData>? data;

  LeaveTypeResponse({this.status, this.data});

  factory LeaveTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$LeaveTypeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveTypeResponseToJson(this);
}
@JsonSerializable()

class LeaveTypeData {
  int? leave_type_id_PK;
  String? name;
  dynamic? type;

  LeaveTypeData({this.leave_type_id_PK, this.name, this.type});


  factory LeaveTypeData.fromJson(Map<String, dynamic> json) =>
      _$LeaveTypeDataFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveTypeDataToJson(this);
}
