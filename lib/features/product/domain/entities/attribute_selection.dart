import 'package:freezed_annotation/freezed_annotation.dart';

part 'attribute_selection.freezed.dart';
part 'attribute_selection.g.dart';

/// The chosen values of one product option, as the API sends and takes it.
@freezed
abstract class AttributeSelection with _$AttributeSelection {
  const factory AttributeSelection({
    required int attributeId,
    @Default(<int>[]) List<int> valueIds,
  }) = _AttributeSelection;

  factory AttributeSelection.fromJson(Map<String, dynamic> json) =>
      _$AttributeSelectionFromJson(json);
}
