import 'package:json_annotation/json_annotation.dart';

part 'photo_urls_model.g.dart';

@JsonSerializable()
class PhotoUrls {
  String small;
  String regular;

  PhotoUrls({
    required this.small,
    required this.regular,
  });

  factory PhotoUrls.fromJson(Map<String, dynamic> json) => _$PhotoUrlsFromJson(json);
  Map<String, dynamic> toJson() => _$PhotoUrlsToJson(this);
}