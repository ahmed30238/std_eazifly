import 'package:eazifly_student/domain/entities/my_programs/get_my_programs_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/get_order_details_entity.dart';

part 'get_my_programs_model.g.dart';

// ─────────────────────────────────────────────
// Root Response Model
// ─────────────────────────────────────────────
@JsonSerializable()
class GetMyProgramsModel extends GetMyProgramsEntity {
  GetMyProgramsModel();

  factory GetMyProgramsModel.fromJson(Map<String, dynamic> json) =>
      _$GetMyProgramsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMyProgramsModelToJson(this);
}

// ─────────────────────────────────────────────
// Main Program Model
// ─────────────────────────────────────────────
@JsonSerializable()
class MyProgramModel extends MyProgramEntity {
  MyProgramModel();

  factory MyProgramModel.fromJson(Map<String, dynamic> json) =>
      _$MyProgramModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyProgramModelToJson(this);
}

// ─────────────────────────────────────────────
// Plan Model
// ─────────────────────────────────────────────
@JsonSerializable()
class ProgramPlanModel extends ProgramPlanEntity {
  ProgramPlanModel();

  factory ProgramPlanModel.fromJson(Map<String, dynamic> json) =>
      _$ProgramPlanModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProgramPlanModelToJson(this);
}

// ─────────────────────────────────────────────
// Subscription Status Model
// ─────────────────────────────────────────────
@JsonSerializable()
class SubscriptionStatusModel extends SubscriptionStatusEntity {
  SubscriptionStatusModel();

  factory SubscriptionStatusModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionStatusModelToJson(this);
}

// ─────────────────────────────────────────────
// Child User Model
// ─────────────────────────────────────────────
@JsonSerializable()
class ChildUserModel extends ChildUserEntity {
  ChildUserModel();

  factory ChildUserModel.fromJson(Map<String, dynamic> json) =>
      _$ChildUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChildUserModelToJson(this);
}

// ─────────────────────────────────────────────
// Order Status Model
// ─────────────────────────────────────────────
@JsonSerializable()
class OrderStatusModel extends OrderStatusEntity {
  OrderStatusModel();

  factory OrderStatusModel.fromJson(Map<String, dynamic> json) =>
      _$OrderStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderStatusModelToJson(this);
}