import 'package:json_annotation/json_annotation.dart';

import '../base_entity/base_entity.dart';

class GetMeetingUrlEntity extends BaseResponseEntity {
  @JsonKey(name: "data")
  String? data;

  GetMeetingUrlEntity({this.data, super.status, super.message});
}
