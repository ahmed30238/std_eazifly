import 'package:json_annotation/json_annotation.dart';

abstract class BaseResponseEntity {
  @JsonKey(name: "status")
  int? status;

  @JsonKey(name: "message")
  String? message;

  BaseResponseEntity({this.status, this.message});
}
