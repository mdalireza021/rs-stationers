import 'package:freezed_annotation/freezed_annotation.dart';

part 'topic.freezed.dart';
part 'topic.g.dart';

/// A static page such as "About us". The list has no body.
@freezed
abstract class Topic with _$Topic {
  const factory Topic({
    required int id,
    required String title,
    String? seName,
    String? body,
  }) = _Topic;

  factory Topic.fromJson(Map<String, dynamic> json) => _$TopicFromJson(json);
}
