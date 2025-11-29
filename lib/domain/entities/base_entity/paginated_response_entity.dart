import 'package:json_annotation/json_annotation.dart';
import '../../../data/models/general_models/pagination_model.dart';
import 'base_entity.dart';

abstract class PaginatedResponseEntity extends BaseResponseEntity {
  @JsonKey(name: "meta")
  GeneralMetaModel? meta;
  @JsonKey(name: "links")
  GeneralLinksModel? links;

  PaginatedResponseEntity({this.meta, this.links, super.status, super.message});
}
