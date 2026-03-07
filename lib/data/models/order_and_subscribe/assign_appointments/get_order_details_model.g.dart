// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_order_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOrderDetailsModel _$GetOrderDetailsModelFromJson(
  Map<String, dynamic> json,
) => GetOrderDetailsModel()
  ..data = json['data'] == null
      ? null
      : GetOrderDetailsDataModel.fromJson(json['data'] as Map<String, dynamic>)
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$GetOrderDetailsModelToJson(
  GetOrderDetailsModel instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'status': instance.status,
  'message': instance.message,
};

GetOrderDetailsDataModel _$GetOrderDetailsDataModelFromJson(
  Map<String, dynamic> json,
) => GetOrderDetailsDataModel()
  ..subscripeDays = json['subscripe_days'] as String?
  ..duration = json['duration'] as String?
  ..numberOfSessionPerWeek = json['number_of_session_per_week'] as String?
  ..startDate = json['start_date'] == null
      ? null
      : DateTime.parse(json['start_date'] as String)
  ..numberOfSessions = (json['number_of_sessions'] as num?)?.toInt()
  ..programIds = (json['program_ids'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  )
  ..subscriptionId = json['subscription_id'] as String?
  ..orderStudentNumber = customInt(json['order_student_number'])
  ..planId = customInt(json['plan_id'])
  ..numberOfSubscriptions = customInt(json['number_of_subscriptions']);

Map<String, dynamic> _$GetOrderDetailsDataModelToJson(
  GetOrderDetailsDataModel instance,
) => <String, dynamic>{
  'subscripe_days': instance.subscripeDays,
  'duration': instance.duration,
  'number_of_session_per_week': instance.numberOfSessionPerWeek,
  'start_date': instance.startDate?.toIso8601String(),
  'number_of_sessions': instance.numberOfSessions,
  'program_ids': instance.programIds,
  'subscription_id': instance.subscriptionId,
  'order_student_number': instance.orderStudentNumber,
  'plan_id': instance.planId,
  'number_of_subscriptions': instance.numberOfSubscriptions,
};
