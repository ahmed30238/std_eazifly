// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_program_groups.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramGroupsModel _$GetProgramGroupsModelFromJson(
  Map<String, dynamic> json,
) => GetProgramGroupsModel()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..data = (json['data'] as List<dynamic>?)
      ?.map((e) => GetProgramGroupsDatum.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetProgramGroupsModelToJson(
  GetProgramGroupsModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GetProgramGroupsDatum _$GetProgramGroupsDatumFromJson(
  Map<String, dynamic> json,
) => GetProgramGroupsDatum()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..plan = json['plan'] == null
      ? null
      : GetProgramGroupsPlan.fromJson(json['plan'] as Map<String, dynamic>)
  ..programId = json['program_id'] as String?
  ..schedule = (json['schedule'] as List<dynamic>?)
      ?.map((e) => Map<String, String>.from(e as Map))
      .toList()
  ..instructorId = json['instructor_id'] as String?
  ..maxUsers = json['max_users'] as String?
  ..status = json['status'] as String?
  ..startAfterDays = json['start_after_days'] as String?
  ..howManySessionCanIgnore = json['how_many_session_can_ignore'] as String?
  ..minimumUsersToStart = json['minimum_users_to_start'] as String?;

Map<String, dynamic> _$GetProgramGroupsDatumToJson(
  GetProgramGroupsDatum instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'plan': instance.plan?.toJson(),
  'program_id': instance.programId,
  'schedule': instance.schedule,
  'instructor_id': instance.instructorId,
  'max_users': instance.maxUsers,
  'status': instance.status,
  'start_after_days': instance.startAfterDays,
  'how_many_session_can_ignore': instance.howManySessionCanIgnore,
  'minimum_users_to_start': instance.minimumUsersToStart,
};

GetProgramGroupsPlan _$GetProgramGroupsPlanFromJson(
  Map<String, dynamic> json,
) => GetProgramGroupsPlan()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..subscripeDays = customInt(json['subscripe_days'])
  ..duration = customInt(json['duration'])
  ..numberOfSessionPerWeek = customInt(json['number_of_session_per_week']);

Map<String, dynamic> _$GetProgramGroupsPlanToJson(
  GetProgramGroupsPlan instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subscripe_days': instance.subscripeDays,
  'duration': instance.duration,
  'number_of_session_per_week': instance.numberOfSessionPerWeek,
};
