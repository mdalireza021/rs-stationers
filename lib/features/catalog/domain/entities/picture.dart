import 'package:freezed_annotation/freezed_annotation.dart';

part 'picture.freezed.dart';
part 'picture.g.dart';

@freezed
abstract class Picture with _$Picture {
  const factory Picture({
    @JsonKey(fromJson: _id) int? id,
    String? imageUrl,
    String? thumbImageUrl,
    String? fullSizeImageUrl,
    String? title,
    String? alternateText,
  }) = _Picture;

  factory Picture.fromJson(Map<String, dynamic> json) =>
      _$PictureFromJson(json);
}

int? _id(Object? value) =>
    value is num ? value.toInt() : int.tryParse('$value');
