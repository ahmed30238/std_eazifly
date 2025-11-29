import 'package:json_annotation/json_annotation.dart';

import '../../../data/models/group_programs_models/get_program_groups.dart';
import '../base_entity/base_entity.dart';
import '../get_order_details_entity.dart';

class GetProgramGroupsEntity extends BaseResponseEntity {
  @JsonKey(name: "data")
  List<GetProgramGroupsDatum>? data;

  GetProgramGroupsEntity({this.data, super.status, super.message});
}

class GetProgramGroupsDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "plan")
  GetProgramGroupsPlan? plan;
  @JsonKey(name: "program_id")
  String? programId;
  List<Map<String, String>>? schedule;
  @JsonKey(name: "instructor_id")
  String? instructorId;
  @JsonKey(name: "max_users")
  String? maxUsers;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "start_after_days")
  String? startAfterDays;
  @JsonKey(name: "how_many_session_can_ignore")
  String? howManySessionCanIgnore;
  @JsonKey(name: "minimum_users_to_start")
  String? minimumUsersToStart;

  GetProgramGroupsDatumEntity({
    this.id,
    this.title,
    this.plan,
    this.programId,
    this.instructorId,
    this.maxUsers,
    this.status,
    this.startAfterDays,
    this.howManySessionCanIgnore,
    this.minimumUsersToStart,
    this.schedule,
  });
}

class GetProgramGroupsPlanEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "subscripe_days", fromJson: customInt)
  int? subscripeDays;
  @JsonKey(name: "duration", fromJson: customInt)
  int? duration;
  @JsonKey(name: "number_of_session_per_week", fromJson: customInt)
  int? numberOfSessionPerWeek;

  GetProgramGroupsPlanEntity({
    this.id,
    this.title,
    this.subscripeDays,
    this.duration,
    this.numberOfSessionPerWeek,
  });
}
