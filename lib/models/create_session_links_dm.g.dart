// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_session_links_dm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSessionLinksDm _$CreateSessionLinksDmFromJson(
        Map<String, dynamic> json) =>
    CreateSessionLinksDm(
      self: json['self'] as String,
      html: json['html'] as String,
      download: json['download'] as String,
      downloadLocation: json['download_location'] as String,
    );

Map<String, dynamic> _$CreateSessionLinksDmToJson(
        CreateSessionLinksDm instance) =>
    <String, dynamic>{
      'self': instance.self,
      'html': instance.html,
      'download': instance.download,
      'download_location': instance.downloadLocation,
    };
