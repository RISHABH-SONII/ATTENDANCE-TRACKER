import 'package:dio/dio.dart';

extension MultipartFileExt on MultipartFile {
  Map<String, dynamic> toJson() => {"file": filename ?? "unknown"};
}