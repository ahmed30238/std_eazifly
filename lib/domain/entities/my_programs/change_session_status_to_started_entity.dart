import 'package:json_annotation/json_annotation.dart';
import '../../../data/models/my_programs/change_session_status_to_started_model.dart';

class ChangeSessionStatusToStartedEntity {
  @JsonKey(name: "data")
  ChangeSessionStatusToStartedDataModel? data;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "status")
  int? status;

  ChangeSessionStatusToStartedEntity({this.data, this.status, this.message});
}

class ChangeSessionStatusToStartedDataEntity {
  @JsonKey(name: "meeting_url")
  String? meetingUrl;
  @JsonKey(name: "host_title")
  String? hostTitle;
  @JsonKey(name: "host_type")
  String? hostType;

  ChangeSessionStatusToStartedDataEntity({
    this.hostTitle,
    this.hostType,
    this.meetingUrl,
  });
}
