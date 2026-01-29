import 'package:json_annotation/json_annotation.dart';

part 'random_image_dto.g.dart';

@JsonSerializable()
class RandomImageDto {
  RandomImageDto({this.url});

  factory RandomImageDto.fromJson(Map<String, dynamic> json) =>
      _$RandomImageDtoFromJson(json);

  final String? url;

  Map<String, dynamic> toJson() => _$RandomImageDtoToJson(this);
}
