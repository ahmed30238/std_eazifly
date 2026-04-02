// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_meeting_url_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMeetingUrlModel _$GetMeetingUrlModelFromJson(Map<String, dynamic> json) =>
    GetMeetingUrlModel()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..data = json['data'] as String?;

Map<String, dynamic> _$GetMeetingUrlModelToJson(GetMeetingUrlModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
