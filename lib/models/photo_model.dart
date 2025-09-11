import 'package:flutter_app/models/photo_urls_model.dart';
import 'package:flutter_app/models/photo_user_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'photo_model.g.dart';

@JsonSerializable()
class PhotoModel {
  String id;
  String? description;
  PhotoUrls urls;
  PhotoUser user;
  int width;
  int height;

  PhotoModel({
    required this.id,
    this.description,
    required this.urls,
    required this.user,
    required this.width,
    required this.height,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) => _$PhotoModelFromJson(json);
  Map<String, dynamic> toJson() => _$PhotoModelToJson(this);
}