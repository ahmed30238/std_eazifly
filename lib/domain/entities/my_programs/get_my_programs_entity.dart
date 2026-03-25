import 'package:json_annotation/json_annotation.dart';

import '../../../data/models/my_programs/get_my_programs_model.dart';
import '../get_order_details_entity.dart';

class GetMyProgramsEntity {
  @JsonKey(name: "data")
  List<MyProgramModel>? data;

  @JsonKey(name: "status")
  int? status;

  @JsonKey(name: "message")
  String? message;

  GetMyProgramsEntity({this.data, this.status, this.message});
}

// ─────────────────────────────────────────────
// Main Program Entity
// ─────────────────────────────────────────────
class MyProgramEntity {
  @JsonKey(name: "main_subscription_id")
  int? mainSubscriptionId;

  @JsonKey(name: "plan")
  ProgramPlanModel? plan;

  @JsonKey(name: "program_id")
  int? programId;

  @JsonKey(name: "program")
  String? program;

  @JsonKey(name: "price")
  String? price;

  @JsonKey(name: "DaysToExpire", fromJson: customInt)
  int? daysToExpire;

  @JsonKey(name: "subscription_date")
  String? subscriptionDate;

  @JsonKey(name: "expire_date")
  String? expireDate;

  @JsonKey(name: "student_number")
  String? studentNumber;

  @JsonKey(name: "subscription_status")
  SubscriptionStatusModel? subscriptionStatus;

  @JsonKey(name: "children_users")
  List<ChildUserModel>? childrenUsers;

  @JsonKey(name: "order_status")
  OrderStatusModel? orderStatus;

  MyProgramEntity({
    this.mainSubscriptionId,
    this.plan,
    this.programId,
    this.program,
    this.price,
    this.daysToExpire,
    this.subscriptionDate,
    this.expireDate,
    this.studentNumber,
    this.subscriptionStatus,
    this.childrenUsers,
    this.orderStatus,
  });
}

// ─────────────────────────────────────────────
// Plan Entity
// ─────────────────────────────────────────────
class ProgramPlanEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "program")
  String? program;

  @JsonKey(name: "price")
  String? price;

  @JsonKey(name: "discount_price")
  String? discountPrice;

  @JsonKey(name: "subscripe_days")
  String? subscripeDays;

  @JsonKey(name: "duration")
  String? duration;

  @JsonKey(name: "number_of_session_per_week")
  String? numberOfSessionPerWeek;

  @JsonKey(name: "is_special_plan")
  bool? isSpecialPlan;

  @JsonKey(name: "type")
  String? type;

  @JsonKey(name: "subscription_plan")
  String? subscriptionPlan;

  ProgramPlanEntity({
    this.id,
    this.program,
    this.price,
    this.discountPrice,
    this.subscripeDays,
    this.duration,
    this.numberOfSessionPerWeek,
    this.isSpecialPlan,
    this.type,
    this.subscriptionPlan,
  });
}

// ─────────────────────────────────────────────
// Subscription Status Entity
// ─────────────────────────────────────────────
class SubscriptionStatusEntity {
  @JsonKey(name: "label")
  String? label;

  @JsonKey(name: "key")
  String? key;

  @JsonKey(name: "color")
  String? color;

  SubscriptionStatusEntity({this.label, this.key, this.color});
}

// ─────────────────────────────────────────────
// Child User Entity
// ─────────────────────────────────────────────
class ChildUserEntity {
  @JsonKey(name: "user_subscription_id")
  int? userSubscriptionId;

  @JsonKey(name: "user_subscription_status")
  String? userSubscriptionStatus;

  @JsonKey(name: "user_id")
  String? userId;

  @JsonKey(name: "name")
  String? name;

  @JsonKey(name: "age")
  String? age;

  @JsonKey(name: "image")
  String? image;

  ChildUserEntity({
    this.userSubscriptionId,
    this.userSubscriptionStatus,
    this.userId,
    this.name,
    this.age,
    this.image,
  });
}

class OrderStatusEntity {
  @JsonKey(name: "order_id")
  int? orderId;

  @JsonKey(name: "order_type")
  String? orderType;

  OrderStatusEntity({this.orderId, this.orderType});
}
