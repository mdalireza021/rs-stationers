// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  orderId: (json['OrderId'] as num?)?.toInt(),
  customOrderNumber: json['CustomOrderNumber'] as String?,
  createdOn: json['CreatedOn'] == null
      ? null
      : DateTime.parse(json['CreatedOn'] as String),
  status: json['Status'] as String?,
  statusName: json['StatusName'] as String?,
  statusHistory:
      (json['StatusHistory'] as List<dynamic>?)
          ?.map((e) => OrderStatusStep.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderStatusStep>[],
  orderStatus: json['OrderStatus'] as String?,
  paymentStatus: json['PaymentStatus'] as String?,
  shippingStatus: json['ShippingStatus'] as String?,
  totals: json['Totals'] == null
      ? null
      : OrderTotals.fromJson(json['Totals'] as Map<String, dynamic>),
  formattedSubTotal: json['FormattedSubTotal'] as String?,
  subTotalDiscount: json['SubTotalDiscount'] as num?,
  formattedSubTotalDiscount: json['FormattedSubTotalDiscount'] as String?,
  formattedShipping: json['FormattedShipping'] as String?,
  paymentMethodAdditionalFee: json['PaymentMethodAdditionalFee'] as num?,
  formattedPaymentMethodAdditionalFee:
      json['FormattedPaymentMethodAdditionalFee'] as String?,
  discount: json['Discount'] as num?,
  formattedDiscount: json['FormattedDiscount'] as String?,
  orderTotal: json['OrderTotal'] as num,
  formattedOrderTotal: json['FormattedOrderTotal'] as String?,
  discounts:
      (json['Discounts'] as List<dynamic>?)
          ?.map((e) => OrderDiscount.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderDiscount>[],
  items:
      (json['Items'] as List<dynamic>?)
          ?.map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderItem>[],
  shippingAddress: json['ShippingAddress'] == null
      ? null
      : Address.fromJson(json['ShippingAddress'] as Map<String, dynamic>),
  billingAddress: json['BillingAddress'] == null
      ? null
      : Address.fromJson(json['BillingAddress'] as Map<String, dynamic>),
  shippingMethodName: json['ShippingMethodName'] as String?,
  isFreeShipping: json['IsFreeShipping'] as bool? ?? false,
  shippingQuote: json['ShippingQuote'] as String?,
  shippingQuoteExpiresAt: json['ShippingQuoteExpiresAt'] == null
      ? null
      : DateTime.parse(json['ShippingQuoteExpiresAt'] as String),
  paymentMethodName: json['PaymentMethodName'] as String?,
  customerNote: json['CustomerNote'] as String?,
  notes:
      (json['Notes'] as List<dynamic>?)
          ?.map((e) => OrderNote.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderNote>[],
  isCancellable: json['IsCancellable'] as bool? ?? false,
  isInvoiceAvailable: json['IsInvoiceAvailable'] as bool? ?? false,
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'OrderId': instance.orderId,
  'CustomOrderNumber': instance.customOrderNumber,
  'CreatedOn': instance.createdOn?.toIso8601String(),
  'Status': instance.status,
  'StatusName': instance.statusName,
  'StatusHistory': instance.statusHistory.map((e) => e.toJson()).toList(),
  'OrderStatus': instance.orderStatus,
  'PaymentStatus': instance.paymentStatus,
  'ShippingStatus': instance.shippingStatus,
  'Totals': instance.totals?.toJson(),
  'FormattedSubTotal': instance.formattedSubTotal,
  'SubTotalDiscount': instance.subTotalDiscount,
  'FormattedSubTotalDiscount': instance.formattedSubTotalDiscount,
  'FormattedShipping': instance.formattedShipping,
  'PaymentMethodAdditionalFee': instance.paymentMethodAdditionalFee,
  'FormattedPaymentMethodAdditionalFee':
      instance.formattedPaymentMethodAdditionalFee,
  'Discount': instance.discount,
  'FormattedDiscount': instance.formattedDiscount,
  'OrderTotal': instance.orderTotal,
  'FormattedOrderTotal': instance.formattedOrderTotal,
  'Discounts': instance.discounts.map((e) => e.toJson()).toList(),
  'Items': instance.items.map((e) => e.toJson()).toList(),
  'ShippingAddress': instance.shippingAddress?.toJson(),
  'BillingAddress': instance.billingAddress?.toJson(),
  'ShippingMethodName': instance.shippingMethodName,
  'IsFreeShipping': instance.isFreeShipping,
  'ShippingQuote': instance.shippingQuote,
  'ShippingQuoteExpiresAt': instance.shippingQuoteExpiresAt?.toIso8601String(),
  'PaymentMethodName': instance.paymentMethodName,
  'CustomerNote': instance.customerNote,
  'Notes': instance.notes.map((e) => e.toJson()).toList(),
  'IsCancellable': instance.isCancellable,
  'IsInvoiceAvailable': instance.isInvoiceAvailable,
};

_OrderStatusStep _$OrderStatusStepFromJson(Map<String, dynamic> json) =>
    _OrderStatusStep(
      status: json['Status'] as String,
      statusName: json['StatusName'] as String,
      date: json['Date'] == null
          ? null
          : DateTime.parse(json['Date'] as String),
      isCompleted: json['IsCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$OrderStatusStepToJson(_OrderStatusStep instance) =>
    <String, dynamic>{
      'Status': instance.status,
      'StatusName': instance.statusName,
      'Date': instance.date?.toIso8601String(),
      'IsCompleted': instance.isCompleted,
    };

_OrderItem _$OrderItemFromJson(Map<String, dynamic> json) => _OrderItem(
  variantId: (json['VariantId'] as num?)?.toInt(),
  catalogProductId: (json['CatalogProductId'] as num?)?.toInt(),
  variantTitle: json['VariantTitle'] as String?,
  sku: json['Sku'] as String?,
  productSeName: json['ProductSeName'] as String?,
  productName: json['ProductName'] as String,
  pictureUrl: json['PictureUrl'] as String?,
  attributeInfo: json['AttributeInfo'] as String?,
  quantity: (json['Quantity'] as num?)?.toInt() ?? 1,
  formattedUnitPrice: json['FormattedUnitPrice'] as String?,
  formattedSubTotal: json['FormattedSubTotal'] as String?,
);

Map<String, dynamic> _$OrderItemToJson(_OrderItem instance) =>
    <String, dynamic>{
      'VariantId': instance.variantId,
      'CatalogProductId': instance.catalogProductId,
      'VariantTitle': instance.variantTitle,
      'Sku': instance.sku,
      'ProductSeName': instance.productSeName,
      'ProductName': instance.productName,
      'PictureUrl': instance.pictureUrl,
      'AttributeInfo': instance.attributeInfo,
      'Quantity': instance.quantity,
      'FormattedUnitPrice': instance.formattedUnitPrice,
      'FormattedSubTotal': instance.formattedSubTotal,
    };

_OrderDiscount _$OrderDiscountFromJson(Map<String, dynamic> json) =>
    _OrderDiscount(
      name: json['Name'] as String?,
      couponCode: json['CouponCode'] as String?,
      formattedAmount: json['FormattedAmount'] as String?,
    );

Map<String, dynamic> _$OrderDiscountToJson(_OrderDiscount instance) =>
    <String, dynamic>{
      'Name': instance.name,
      'CouponCode': instance.couponCode,
      'FormattedAmount': instance.formattedAmount,
    };

_OrderNote _$OrderNoteFromJson(Map<String, dynamic> json) => _OrderNote(
  note: json['Note'] as String,
  createdOn: json['CreatedOn'] == null
      ? null
      : DateTime.parse(json['CreatedOn'] as String),
);

Map<String, dynamic> _$OrderNoteToJson(_OrderNote instance) =>
    <String, dynamic>{
      'Note': instance.note,
      'CreatedOn': instance.createdOn?.toIso8601String(),
    };
