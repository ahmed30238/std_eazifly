import 'package:eazifly_student/domain/entities/group_programs/get_program_group_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/get_order_details_entity.dart';

part 'get_program_groups.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramGroupsModel extends GetProgramGroupsEntity {
  GetProgramGroupsModel();

  factory GetProgramGroupsModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramGroupsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramGroupsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramGroupsDatum extends GetProgramGroupsDatumEntity {
  GetProgramGroupsDatum();

  factory GetProgramGroupsDatum.fromJson(Map<String, dynamic> json) =>
      _$GetProgramGroupsDatumFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramGroupsDatumToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramGroupsPlan extends GetProgramGroupsPlanEntity {
  GetProgramGroupsPlan();

  factory GetProgramGroupsPlan.fromJson(Map<String, dynamic> json) =>
      _$GetProgramGroupsPlanFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramGroupsPlanToJson(this);
}
