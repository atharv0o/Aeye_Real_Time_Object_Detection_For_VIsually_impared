// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user_collection_dm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentUserCollectionDm _$CurrentUserCollectionDmFromJson(
        Map<String, dynamic> json) =>
    CurrentUserCollectionDm(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      publishedAt: DateTime.parse(json['published_at'] as String),
      lastCollectedAt: DateTime.parse(json['last_collected_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      coverPhoto: json['cover_photo'],
      user: json['user'],
    );

Map<String, dynamic> _$CurrentUserCollectionDmToJson(
        CurrentUserCollectionDm instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'published_at': instance.publishedAt.toIso8601String(),
      'last_collected_at': instance.lastCollectedAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'cover_photo': instance.coverPhoto,
      'user': instance.user,
    };
