import 'package:json_annotation/json_annotation.dart';

part 'check_in_response.g.dart';

@JsonSerializable()
class CheckInResponse {
  bool? status;
  String? message;
  int? id;

  CheckInResponse({this.status, this.message, this.id});

  factory CheckInResponse.fromJson(Map<String, dynamic> json) => _$CheckInResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CheckInResponseToJson(this);
}
