import 'package:freezed_annotation/freezed_annotation.dart';

part 'manufacturer.freezed.dart';
part 'manufacturer.g.dart';

/// A brand.
@freezed
abstract class Manufacturer with _$Manufacturer {
  const factory Manufacturer({
    required int id,
    required String name,
    String? pictureUrl,
  }) = _Manufacturer;

  factory Manufacturer.fromJson(Map<String, dynamic> json) =>
      _$ManufacturerFromJson(json);
}
