import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_slider.freezed.dart';
part 'home_slider.g.dart';

@freezed
abstract class HomeSlider with _$HomeSlider {
  const factory HomeSlider({
    @Default(false) bool isEnabled,
    @Default(false) bool autoPlay,
    @Default(5) int autoPlayTimeout,
    @Default(<Slide>[]) List<Slide> sliders,
  }) = _HomeSlider;

  factory HomeSlider.fromJson(Map<String, dynamic> json) =>
      _$HomeSliderFromJson(json);
}

@freezed
abstract class Slide with _$Slide {
  const factory Slide({
    required int id,
    String? pictureUrl,
    String? mobilePictureUrl,
    String? title,
    String? linkType,
    int? entityId,
    String? seName,
    String? url,
  }) = _Slide;

  factory Slide.fromJson(Map<String, dynamic> json) => _$SlideFromJson(json);
}
