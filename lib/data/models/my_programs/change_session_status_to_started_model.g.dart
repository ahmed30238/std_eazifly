// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_session_status_to_started_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeSessionStatusToStartedModel _$ChangeSessionStatusToStartedModelFromJson(
  Map<String, dynamic> json,
) => ChangeSessionStatusToStartedModel()
  ..data = json['data'] == null
      ? null
      : ChangeSessionStatusToStartedDataModel.fromJson(
          json['data'] as Map<String, dynamic>,
        )
  ..message = json['message'] as String?
  ..status = (json['status'] as num?)?.toInt();

Map<String, dynamic> _$ChangeSessionStatusToStartedModelToJson(
  ChangeSessionStatusToStartedModel instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'message': instance.message,
  'status': instance.status,
};

ChangeSessionStatusToStartedDataModel
_$ChangeSessionStatusToStartedDataModelFromJson(Map<String, dynamic> json) =>
    ChangeSessionStatusToStartedDataModel()
      ..meetingUrl = json['meeting_url'] as String?
      ..hostTitle = json['host_title'] as String?
      ..hostType = json['host_type'] as String?;

Map<String, dynamic> _$ChangeSessionStatusToStartedDataModelToJson(
  ChangeSessionStatusToStartedDataModel instance,
) => <String, dynamic>{
  'meeting_url': instance.meetingUrl,
  'host_title': instance.hostTitle,
  'host_type': instance.hostType,
};
