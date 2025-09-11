import 'package:json_annotation/json_annotation.dart';

part 'photo_user_model.g.dart';

@JsonSerializable()
class PhotoUser {
  String name;

  PhotoUser({
    required this.name,
  });

  factory PhotoUser.fromJson(Map<String, dynamic> json) => _$PhotoUserFromJson(json);
  Map<String, dynamic> toJson() => _$PhotoUserToJson(this);
}