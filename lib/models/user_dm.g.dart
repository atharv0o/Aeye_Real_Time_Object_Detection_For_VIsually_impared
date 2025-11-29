// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDm _$UserDmFromJson(Map<String, dynamic> json) => UserDm(
      id: json['id'] as String,
      username: json['username'] as String,
      name: json['name'] as String,
      firstName: json['first_name'] as String,
      links: UserLinksDm.fromJson(json['links'] as Map<String, dynamic>),
      profileImage: ProfileImageDm.fromJson(
          json['profile_image'] as Map<String, dynamic>),
      totalCollections: (json['total_collections'] as num).toInt(),
      totalLikes: (json['total_likes'] as num).toInt(),
      totalPhotos: (json['total_photos'] as num).toInt(),
      lastName: json['last_name'] as String?,
      portfolioUrl: json['portfolio_url'] as String?,
      bio: json['bio'] as String?,
    );

Map<String, dynamic> _$UserDmToJson(UserDm instance) => <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'portfolio_url': instance.portfolioUrl,
      'bio': instance.bio,
      'links': instance.links.toJson(),
      'profile_image': instance.profileImage.toJson(),
      'total_collections': instance.totalCollections,
      'total_likes': instance.totalLikes,
      'total_photos': instance.totalPhotos,
    };
