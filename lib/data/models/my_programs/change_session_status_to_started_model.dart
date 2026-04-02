import 'package:json_annotation/json_annotation.dart';
import '../../../domain/entities/my_programs/change_session_status_to_started_entity.dart';

part 'change_session_status_to_started_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ChangeSessionStatusToStartedModel
    extends ChangeSessionStatusToStartedEntity {
  ChangeSessionStatusToStartedModel();

  factory ChangeSessionStatusToStartedModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ChangeSessionStatusToStartedModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ChangeSessionStatusToStartedModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChangeSessionStatusToStartedDataModel
    extends ChangeSessionStatusToStartedDataEntity {
  ChangeSessionStatusToStartedDataModel();

  factory ChangeSessionStatusToStartedDataModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ChangeSessionStatusToStartedDataModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ChangeSessionStatusToStartedDataModelToJson(this);
}
