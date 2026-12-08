// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderHistory _$OrderHistoryFromJson(Map<String, dynamic> json) =>
    _OrderHistory(
      orders:
          (json['Orders'] as List<dynamic>?)
              ?.map((e) => OrderEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <OrderEntry>[],
      pageNumber: (json['PageNumber'] as num?)?.toInt() ?? 1,
      totalPages: (json['TotalPages'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OrderHistoryToJson(_OrderHistory instance) =>
    <String, dynamic>{
      'Orders': instance.orders.map((e) => e.toJson()).toList(),
      'PageNumber': instance.pageNumber,
      'TotalPages': instance.totalPages,
    };

_OrderEntry _$OrderEntryFromJson(Map<String, dynamic> json) => _OrderEntry(
  orderId: (json['OrderId'] as num).toInt(),
  customOrderNumber: json['CustomOrderNumber'] as String?,
  createdOn: json['CreatedOn'] == null
      ? null
      : DateTime.parse(json['CreatedOn'] as String),
  status: json['Status'] as String?,
  statusName: json['StatusName'] as String?,
  paymentMethodName: json['PaymentMethodName'] as String?,
  orderStatus: json['OrderStatus'] as String?,
  shippingStatus: json['ShippingStatus'] as String?,
  itemCount: (json['ItemCount'] as num?)?.toInt() ?? 0,
  formattedOrderTotal: json['FormattedOrderTotal'] as String?,
);

Map<String, dynamic> _$OrderEntryToJson(_OrderEntry instance) =>
    <String, dynamic>{
      'OrderId': instance.orderId,
      'CustomOrderNumber': instance.customOrderNumber,
      'CreatedOn': instance.createdOn?.toIso8601String(),
      'Status': instance.status,
      'StatusName': instance.statusName,
      'PaymentMethodName': instance.paymentMethodName,
      'OrderStatus': instance.orderStatus,
      'ShippingStatus': instance.shippingStatus,
      'ItemCount': instance.itemCount,
      'FormattedOrderTotal': instance.formattedOrderTotal,
    };

_ReorderResult _$ReorderResultFromJson(Map<String, dynamic> json) =>
    _ReorderResult(
      addedProducts: (json['AddedProducts'] as num?)?.toInt() ?? 0,
      warnings:
          (json['Warnings'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$ReorderResultToJson(_ReorderResult instance) =>
    <String, dynamic>{
      'AddedProducts': instance.addedProducts,
      'Warnings': instance.warnings,
    };
