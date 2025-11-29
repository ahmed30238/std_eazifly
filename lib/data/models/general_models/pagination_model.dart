import 'package:json_annotation/json_annotation.dart';
import '../../../domain/entities/base_entity/pagination_entity.dart';

part 'pagination_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralMetaModel extends GeneralMetaEntity {
  GeneralMetaModel();

  factory GeneralMetaModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralMetaModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralLinksModel extends GeneralLinksEntity {
  GeneralLinksModel();

  factory GeneralLinksModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralLinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralLinksModelToJson(this);
}
