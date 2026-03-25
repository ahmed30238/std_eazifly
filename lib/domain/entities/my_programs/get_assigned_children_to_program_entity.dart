import 'package:eazifly_student/data/models/my_programs/get_assigned_children_to_program_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAssignedChildrenToProgramEntity {
  @JsonKey(name: "data")
  List<GetAssignedChildrenToProgramDatumModel>? data;

  @JsonKey(name: "status")
  int? status;

  @JsonKey(name: "message")
  String? message;

  @JsonKey(name: "meta")
  GetAssignedChildrenToProgramMetaModel? meta;

  GetAssignedChildrenToProgramEntity({
    this.data,
    this.status,
    this.message,
    this.meta,
  });
}

// ─── Datum ────────────────────────────────────────────────────────────────────

class GetAssignedChildrenToProgramDatumEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "first_name")
  String? firstName;

  @JsonKey(name: "last_name")
  String? lastName;

  @JsonKey(name: "user_name")
  String? userName;

  @JsonKey(name: "email")
  String? email;

  @JsonKey(name: "parent_id")
  String? parentId;

  @JsonKey(name: "phone")
  String? phone;

  @JsonKey(name: "whats_app")
  String? whatsApp;

  @JsonKey(name: "image")
  String? image;

  @JsonKey(name: "gender")
  String? gender;

  @JsonKey(name: "parent_name")
  String? parentName;

  @JsonKey(name: "user_coupon")
  dynamic userCoupon;

  @JsonKey(name: "bonus")
  String? bonus;

  @JsonKey(name: "childrens")
  List<dynamic>? childrens;

  @JsonKey(name: "age")
  String? age;

  @JsonKey(name: "token")
  dynamic token;

  @JsonKey(name: "is_guest")
  dynamic isGuest;

  @JsonKey(name: "fcm_token")
  dynamic fcmToken;

  @JsonKey(name: "created_at")
  DateTime? createdAt;

  @JsonKey(name: "last_active_at")
  dynamic lastActiveAt;

  /// الريسبونس الجديد بيرجعها كـ String (مثال: "2026-04-06") مش DateTime
  @JsonKey(name: "renew_data")
  String? renewData;

  @JsonKey(name: "instructor_assiigned_data")
  InstructorAssiignedDataModel? instructorAssiignedData;

  @JsonKey(name: "status_label")
  GetAssignedChildrenToProgramStatusLabelModel? statusLabel;

  @JsonKey(name: "programs")
  List<GetAssignedChildrenToProgramProgramModel>? programs;

  @JsonKey(name: "programs_subscriptions")
  List<GetAssignedChildrenToProgramProgramModel>? programsSubscriptions;

  @JsonKey(name: "user_subscriptions")
  List<GetAssignedChildrenUserSubscriptionModel>? userSubscriptions;

  @JsonKey(name: "chat_id")
  dynamic chatId;

  @JsonKey(name: "next_session")
  GetAssignedChildrenNextSessionModel? nextSession;

  @JsonKey(name: "expire_date")
  DateTime? expireDate;

  @JsonKey(name: "show")
  dynamic show;

  GetAssignedChildrenToProgramDatumEntity({
    this.id,
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.parentId,
    this.phone,
    this.whatsApp,
    this.image,
    this.gender,
    this.parentName,
    this.userCoupon,
    this.bonus,
    this.childrens,
    this.age,
    this.token,
    this.isGuest,
    this.fcmToken,
    this.createdAt,
    this.lastActiveAt,
    this.renewData,
    this.instructorAssiignedData,
    this.statusLabel,
    this.programs,
    this.programsSubscriptions,
    this.userSubscriptions,
    this.chatId,
    this.show,
    this.nextSession,
  });
}

// ─── UserSubscription ─────────────────────────────────────────────────────────

class GetAssignedChildrenUserSubscriptionEntity {
  @JsonKey(name: "user_subscription_id")
  int? userSubscriptionId;

  @JsonKey(name: "user_subscription_status")
  String? userSubscriptionStatus;

  @JsonKey(name: "subscription_id")
  int? subscriptionId;

  @JsonKey(name: "subscription_status")
  String? subscriptionStatus;

  GetAssignedChildrenUserSubscriptionEntity({
    this.userSubscriptionId,
    this.userSubscriptionStatus,
    this.subscriptionId,
    this.subscriptionStatus,
  });
}

// ─── Program ──────────────────────────────────────────────────────────────────

class GetAssignedChildrenToProgramProgramEntity {
  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "image")
  String? image;

  GetAssignedChildrenToProgramProgramEntity({this.title, this.image});
}

// ─── StatusLabel ──────────────────────────────────────────────────────────────

class GetAssignedChildrenToProgramStatusLabelEntity {
  @JsonKey(name: "label")
  String? label;

  @JsonKey(name: "color")
  String? color;

  @JsonKey(name: "key")
  String? key;

  GetAssignedChildrenToProgramStatusLabelEntity({
    this.label,
    this.color,
    this.key,
  });
}

// ─── InstructorAssignedData ───────────────────────────────────────────────────

class InstructorAssiignedDataEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "name")
  String? name;

  @JsonKey(name: "phone")
  String? phone;

  @JsonKey(name: "image")
  String? image;

  InstructorAssiignedDataEntity({this.id, this.name, this.phone, this.image});
}

// ─── Meta ─────────────────────────────────────────────────────────────────────

class GetAssignedChildrenToProgramMetaEntity {
  @JsonKey(name: "current_page")
  int? currentPage;

  @JsonKey(name: "last_page")
  int? lastPage;

  @JsonKey(name: "per_page")
  int? perPage;

  @JsonKey(name: "total")
  int? total;

  GetAssignedChildrenToProgramMetaEntity({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
  });
}
