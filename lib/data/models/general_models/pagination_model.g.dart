// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralMetaModel _$GeneralMetaModelFromJson(Map<String, dynamic> json) =>
    GeneralMetaModel()
      ..currentPage = (json['current_page'] as num?)?.toInt()
      ..lastPage = (json['last_page'] as num?)?.toInt()
      ..perPage = (json['per_page'] as num?)?.toInt()
      ..total = (json['total'] as num?)?.toInt();

Map<String, dynamic> _$GeneralMetaModelToJson(GeneralMetaModel instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'per_page': instance.perPage,
      'total': instance.total,
    };

GeneralLinksModel _$GeneralLinksModelFromJson(Map<String, dynamic> json) =>
    GeneralLinksModel();

Map<String, dynamic> _$GeneralLinksModelToJson(GeneralLinksModel instance) =>
    <String, dynamic>{};
