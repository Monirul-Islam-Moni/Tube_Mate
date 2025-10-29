import 'package:json_annotation/json_annotation.dart';

part 'default.g.dart';

@JsonSerializable()
class Default {
  @JsonKey(name: "url")
  final String? url;
  @JsonKey(name: "width")
  final int? width;
  @JsonKey(name: "height")
  final int? height;

  Default({
    this.url,
    this.width,
    this.height,
  });

  Default copyWith({
    String? url,
    int? width,
    int? height,
  }) =>
      Default(
        url: url ?? this.url,
        width: width ?? this.width,
        height: height ?? this.height,
      );

  factory Default.fromJson(Map<String, dynamic> json) => _$DefaultFromJson(json);

  Map<String, dynamic> toJson() => _$DefaultToJson(this);
}