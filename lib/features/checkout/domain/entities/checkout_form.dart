import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../addresses/domain/entities/address.dart';

part 'checkout_form.freezed.dart';

/// Where to deliver: a saved address, or a whole one typed by a guest.
@freezed
sealed class CheckoutAddress with _$CheckoutAddress {
  const factory CheckoutAddress.saved(int id) = SavedAddress;
  const factory CheckoutAddress.typed(Address address) = TypedAddress;
}

const cashOnDelivery = 'Payments.CashOnDelivery';

@freezed
abstract class CheckoutForm with _$CheckoutForm {
  const CheckoutForm._();

  const factory CheckoutForm({
    required CheckoutAddress shipping,

    /// Null bills the delivery address.
    CheckoutAddress? billing,
    required int shippingMethodId,
    String? customerNote,
  }) = _CheckoutForm;

  /// The request body. Each address is sent as an id or whole, never both.
  Map<String, dynamic> toBody({num? expectedTotal}) {
    Map<String, dynamic> address(String name, CheckoutAddress value) =>
        switch (value) {
          SavedAddress(:final id) => {'${name}Id': id},
          TypedAddress(:final address) => {name: address.toBody()},
        };
    final note = customerNote?.trim();
    return {
      ...address('ShippingAddress', shipping),
      if (billing != null) ...address('BillingAddress', billing!),
      'ShippingMethodId': shippingMethodId,
      'PaymentMethod': cashOnDelivery,
      if (note != null && note.isNotEmpty) 'CustomerNote': note,
      'ExpectedTotal': ?expectedTotal,
    };
  }
}
