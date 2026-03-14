// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_programs_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMyProgramsModel _$GetMyProgramsModelFromJson(Map<String, dynamic> json) =>
    GetMyProgramsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => MyProgramModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetMyProgramsModelToJson(GetMyProgramsModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };

MyProgramModel _$MyProgramModelFromJson(Map<String, dynamic> json) =>
    MyProgramModel()
      ..mainSubscriptionId = (json['main_subscription_id'] as num?)?.toInt()
      ..plan = json['plan'] == null
          ? null
          : ProgramPlanModel.fromJson(json['plan'] as Map<String, dynamic>)
      ..programId = (json['program_id'] as num?)?.toInt()
      ..program = json['program'] as String?
      ..price = json['price'] as String?
      ..daysToExpire = (json['DaysToExpire'] as num?)?.toInt()
      ..subscriptionDate = json['subscription_date'] as String?
      ..expireDate = json['expire_date'] as String?
      ..studentNumber = json['student_number'] as String?
      ..subscriptionStatus = json['subscription_status'] == null
          ? null
          : SubscriptionStatusModel.fromJson(
              json['subscription_status'] as Map<String, dynamic>,
            )
      ..childrenUsers = (json['children_users'] as List<dynamic>?)
          ?.map((e) => ChildUserModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..orderStatus = json['order_status'] == null
          ? null
          : OrderStatusModel.fromJson(
              json['order_status'] as Map<String, dynamic>,
            );

Map<String, dynamic> _$MyProgramModelToJson(MyProgramModel instance) =>
    <String, dynamic>{
      'main_subscription_id': instance.mainSubscriptionId,
      'plan': instance.plan,
      'program_id': instance.programId,
      'program': instance.program,
      'price': instance.price,
      'DaysToExpire': instance.daysToExpire,
      'subscription_date': instance.subscriptionDate,
      'expire_date': instance.expireDate,
      'student_number': instance.studentNumber,
      'subscription_status': instance.subscriptionStatus,
      'children_users': instance.childrenUsers,
      'order_status': instance.orderStatus,
    };

ProgramPlanModel _$ProgramPlanModelFromJson(Map<String, dynamic> json) =>
    ProgramPlanModel()
      ..id = (json['id'] as num?)?.toInt()
      ..program = json['program'] as String?
      ..price = json['price'] as String?
      ..discountPrice = json['discount_price'] as String?
      ..subscripeDays = json['subscripe_days'] as String?
      ..duration = json['duration'] as String?
      ..numberOfSessionPerWeek = json['number_of_session_per_week'] as String?
      ..isSpecialPlan = json['is_special_plan'] as bool?
      ..type = json['type'] as String?
      ..subscriptionPlan = json['subscription_plan'] as String?;

Map<String, dynamic> _$ProgramPlanModelToJson(ProgramPlanModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'program': instance.program,
      'price': instance.price,
      'discount_price': instance.discountPrice,
      'subscripe_days': instance.subscripeDays,
      'duration': instance.duration,
      'number_of_session_per_week': instance.numberOfSessionPerWeek,
      'is_special_plan': instance.isSpecialPlan,
      'type': instance.type,
      'subscription_plan': instance.subscriptionPlan,
    };

SubscriptionStatusModel _$SubscriptionStatusModelFromJson(
  Map<String, dynamic> json,
) => SubscriptionStatusModel()
  ..label = json['label'] as String?
  ..key = json['key'] as String?
  ..color = json['color'] as String?;

Map<String, dynamic> _$SubscriptionStatusModelToJson(
  SubscriptionStatusModel instance,
) => <String, dynamic>{
  'label': instance.label,
  'key': instance.key,
  'color': instance.color,
};

ChildUserModel _$ChildUserModelFromJson(Map<String, dynamic> json) =>
    ChildUserModel()
      ..userSubscriptionId = (json['user_subscription_id'] as num?)?.toInt()
      ..userSubscriptionStatus = json['user_subscription_status'] as String?
      ..userId = json['user_id'] as String?
      ..name = json['name'] as String?
      ..age = json['age'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$ChildUserModelToJson(ChildUserModel instance) =>
    <String, dynamic>{
      'user_subscription_id': instance.userSubscriptionId,
      'user_subscription_status': instance.userSubscriptionStatus,
      'user_id': instance.userId,
      'name': instance.name,
      'age': instance.age,
      'image': instance.image,
    };

OrderStatusModel _$OrderStatusModelFromJson(Map<String, dynamic> json) =>
    OrderStatusModel()
      ..orderId = (json['order_id'] as num?)?.toInt()
      ..orderType = json['order_type'] as String?;

Map<String, dynamic> _$OrderStatusModelToJson(OrderStatusModel instance) =>
    <String, dynamic>{
      'order_id': instance.orderId,
      'order_type': instance.orderType,
    };
