// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_session_dm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSessionDm _$CreateSessionDmFromJson(Map<String, dynamic> json) =>
    CreateSessionDm(
      id: json['id'] as String,
      slug: json['slug'] as String,
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
      color: json['color'] as String,
      blurHash: json['blur_hash'] as String?,
      description: json['description'] as String?,
      urls: UrlsDm.fromJson(json['urls'] as Map<String, dynamic>),
      links:
          CreateSessionLinksDm.fromJson(json['links'] as Map<String, dynamic>),
      currentUserCollections: json['current_user_collections'] as List<dynamic>,
      user: UserDm.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateSessionDmToJson(CreateSessionDm instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'width': instance.width,
      'height': instance.height,
      'color': instance.color,
      'blur_hash': instance.blurHash,
      'description': instance.description,
      'urls': instance.urls.toJson(),
      'links': instance.links.toJson(),
      'current_user_collections': instance.currentUserCollections,
      'user': instance.user.toJson(),
    };
