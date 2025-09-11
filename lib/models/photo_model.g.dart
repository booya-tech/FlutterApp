// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhotoModel _$PhotoModelFromJson(Map<String, dynamic> json) => PhotoModel(
  id: json['id'] as String,
  description: json['description'] as String?,
  urls: PhotoUrls.fromJson(json['urls'] as Map<String, dynamic>),
  user: PhotoUser.fromJson(json['user'] as Map<String, dynamic>),
  width: (json['width'] as num).toInt(),
  height: (json['height'] as num).toInt(),
);

Map<String, dynamic> _$PhotoModelToJson(PhotoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description': instance.description,
      'urls': instance.urls,
      'user': instance.user,
      'width': instance.width,
      'height': instance.height,
    };
