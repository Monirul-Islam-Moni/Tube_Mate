import 'package:json_annotation/json_annotation.dart';
import 'package:tube_mate/data/models/ytVideo/thumbnails.dart';
import 'localized.dart';

part 'snippet.g.dart';

@JsonSerializable()
class Snippet {
  @JsonKey(name: "publishedAt")
  final DateTime? publishedAt;
  @JsonKey(name: "channelId")
  final String? channelId;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "description")
  final String? description;
  @JsonKey(name: "thumbnails")
  final Thumbnails? thumbnails;
  @JsonKey(name: "channelTitle")
  final String? channelTitle;
  @JsonKey(name: "categoryId")
  final String? categoryId;
  @JsonKey(name: "liveBroadcastContent")
  final String? liveBroadcastContent;
  @JsonKey(name: "defaultLanguage")
  final String? defaultLanguage;
  @JsonKey(name: "localized")
  final Localized? localized;
  @JsonKey(name: "defaultAudioLanguage")
  final String? defaultAudioLanguage;

  Snippet({
    this.publishedAt,
    this.channelId,
    this.title,
    this.description,
    this.thumbnails,
    this.channelTitle,
    this.categoryId,
    this.liveBroadcastContent,
    this.defaultLanguage,
    this.localized,
    this.defaultAudioLanguage,
  });

  Snippet copyWith({
    DateTime? publishedAt,
    String? channelId,
    String? title,
    String? description,
    Thumbnails? thumbnails,
    String? channelTitle,
    String? categoryId,
    String? liveBroadcastContent,
    String? defaultLanguage,
    Localized? localized,
    String? defaultAudioLanguage,
  }) =>
      Snippet(
        publishedAt: publishedAt ?? this.publishedAt,
        channelId: channelId ?? this.channelId,
        title: title ?? this.title,
        description: description ?? this.description,
        thumbnails: thumbnails ?? this.thumbnails,
        channelTitle: channelTitle ?? this.channelTitle,
        categoryId: categoryId ?? this.categoryId,
        liveBroadcastContent: liveBroadcastContent ?? this.liveBroadcastContent,
        defaultLanguage: defaultLanguage ?? this.defaultLanguage,
        localized: localized ?? this.localized,
        defaultAudioLanguage: defaultAudioLanguage ?? this.defaultAudioLanguage,
      );

  factory Snippet.fromJson(Map<String, dynamic> json) => _$SnippetFromJson(json);

  Map<String, dynamic> toJson() => _$SnippetToJson(this);
}
