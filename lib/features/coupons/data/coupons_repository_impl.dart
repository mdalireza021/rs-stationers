import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../domain/entities/coupon.dart';
import '../domain/repositories/coupons_repository.dart';

class CouponsRepositoryImpl implements CouponsRepository {
  const CouponsRepositoryImpl(this._api);

  final ApiClient _api;

  static Json _form(String code, int? addressId) => {
    'CouponCode': code.trim(),
    'ShippingAddressId': ?addressId,
  };

  static Json? _query(int? addressId) =>
      addressId == null ? null : {'ShippingAddressId': addressId};

  @override
  Future<List<AvailableCoupon>> available() async {
    final data = (await _api.get(Endpoints.availableCoupons)).object;
    return [
      for (final item in data['Items'] as List? ?? const [])
        AvailableCoupon.fromJson(item as Json),
    ];
  }

  @override
  Future<CouponBreakdown> validate(
    String code, {
    int? shippingAddressId,
  }) async => CouponBreakdown.fromJson(
    (await _api.post(
      Endpoints.validateCoupon,
      data: _form(code, shippingAddressId),
    )).object,
  );

  @override
  Future<CouponBreakdown> apply(String code, {int? shippingAddressId}) async =>
      CouponBreakdown.fromJson(
        (await _api.post(
          Endpoints.applyCoupon,
          data: _form(code, shippingAddressId),
        )).object,
      );

  @override
  Future<CouponBreakdown> applied({int? shippingAddressId}) async =>
      CouponBreakdown.fromJson(
        (await _api.get(
          Endpoints.appliedCoupon,
          query: _query(shippingAddressId),
        )).object,
      );

  @override
  Future<CouponBreakdown?> remove({int? shippingAddressId}) async {
    final response = await _api.delete(
      Endpoints.appliedCoupon,
      query: _query(shippingAddressId),
    );
    // `Data` is null when the cart cannot be priced as it is (for example
    // while it is empty): the coupon is still off.
    final data = response.data;
    return data is Json ? CouponBreakdown.fromJson(data) : null;
  }
}
