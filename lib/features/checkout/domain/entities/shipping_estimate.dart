import 'package:freezed_annotation/freezed_annotation.dart';

part 'shipping_estimate.freezed.dart';
part 'shipping_estimate.g.dart';

@freezed
abstract class ShippingEstimate with _$ShippingEstimate {
  const factory ShippingEstimate({
    @Default(<ShippingOption>[]) List<ShippingOption> shippingOptions,
    @Default(false) bool isFreeShipping,
    num? amountToFreeShipping,
    String? formattedAmountToFreeShipping,
    @Default(<String>[]) List<String> warnings,
  }) = _ShippingEstimate;

  factory ShippingEstimate.fromJson(Map<String, dynamic> json) =>
      _$ShippingEstimateFromJson(json);
}

@freezed
abstract class ShippingOption with _$ShippingOption {
  const factory ShippingOption({
    required int shippingMethodId,
    required String name,
    String? description,
    String? formattedRate,
  }) = _ShippingOption;

  factory ShippingOption.fromJson(Map<String, dynamic> json) =>
      _$ShippingOptionFromJson(json);
}
