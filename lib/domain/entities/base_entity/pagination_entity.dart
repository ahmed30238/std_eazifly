import 'package:json_annotation/json_annotation.dart';

class GeneralMetaEntity {
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "last_page")
  int? lastPage;
  @JsonKey(name: "per_page")
  int? perPage;
  @JsonKey(name: "total")
  int? total;

  GeneralMetaEntity({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
  });
}

class GeneralLinksEntity {
  GeneralLinksEntity();
}
