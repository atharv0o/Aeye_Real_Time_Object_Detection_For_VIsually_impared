// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_res_dm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedResDm _$PaginatedResDmFromJson(Map<String, dynamic> json) =>
    PaginatedResDm(
      total: (json['total'] as num).toInt(),
      totalPages: (json['total_pages'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => CreateSessionDm.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PaginatedResDmToJson(PaginatedResDm instance) =>
    <String, dynamic>{
      'total': instance.total,
      'total_pages': instance.totalPages,
      'results': instance.results,
    };
