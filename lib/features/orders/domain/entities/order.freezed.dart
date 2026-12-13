// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Order {

 int? get orderId; String? get customOrderNumber; DateTime? get createdOn; String? get status; String? get statusName; List<OrderStatusStep> get statusHistory; String? get orderStatus; String? get paymentStatus; String? get shippingStatus;/// The amounts as the server worked them out. Null from an older server.
 OrderTotals? get totals; String? get formattedSubTotal; num? get subTotalDiscount; String? get formattedSubTotalDiscount; String? get formattedShipping; num? get paymentMethodAdditionalFee; String? get formattedPaymentMethodAdditionalFee; num? get discount; String? get formattedDiscount; num get orderTotal; String? get formattedOrderTotal; List<OrderDiscount> get discounts; List<OrderItem> get items; Address? get shippingAddress; Address? get billingAddress; String? get shippingMethodName; bool get isFreeShipping;/// Only on a checkout summary: sent back to place the order.
 String? get shippingQuote; DateTime? get shippingQuoteExpiresAt; String? get paymentMethodName; String? get customerNote; List<OrderNote> get notes; bool get isCancellable; bool get isInvoiceAvailable;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Order;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.customOrderNumber, _this.customOrderNumber) || other.customOrderNumber == _this.customOrderNumber)&&(identical(other.createdOn, _this.createdOn) || other.createdOn == _this.createdOn)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&const DeepCollectionEquality().equals(other.statusHistory, _this.statusHistory)&&(identical(other.orderStatus, _this.orderStatus) || other.orderStatus == _this.orderStatus)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.shippingStatus, _this.shippingStatus) || other.shippingStatus == _this.shippingStatus)&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&(identical(other.formattedSubTotal, _this.formattedSubTotal) || other.formattedSubTotal == _this.formattedSubTotal)&&(identical(other.subTotalDiscount, _this.subTotalDiscount) || other.subTotalDiscount == _this.subTotalDiscount)&&(identical(other.formattedSubTotalDiscount, _this.formattedSubTotalDiscount) || other.formattedSubTotalDiscount == _this.formattedSubTotalDiscount)&&(identical(other.formattedShipping, _this.formattedShipping) || other.formattedShipping == _this.formattedShipping)&&(identical(other.paymentMethodAdditionalFee, _this.paymentMethodAdditionalFee) || other.paymentMethodAdditionalFee == _this.paymentMethodAdditionalFee)&&(identical(other.formattedPaymentMethodAdditionalFee, _this.formattedPaymentMethodAdditionalFee) || other.formattedPaymentMethodAdditionalFee == _this.formattedPaymentMethodAdditionalFee)&&(identical(other.discount, _this.discount) || other.discount == _this.discount)&&(identical(other.formattedDiscount, _this.formattedDiscount) || other.formattedDiscount == _this.formattedDiscount)&&(identical(other.orderTotal, _this.orderTotal) || other.orderTotal == _this.orderTotal)&&(identical(other.formattedOrderTotal, _this.formattedOrderTotal) || other.formattedOrderTotal == _this.formattedOrderTotal)&&const DeepCollectionEquality().equals(other.discounts, _this.discounts)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.shippingAddress, _this.shippingAddress) || other.shippingAddress == _this.shippingAddress)&&(identical(other.billingAddress, _this.billingAddress) || other.billingAddress == _this.billingAddress)&&(identical(other.shippingMethodName, _this.shippingMethodName) || other.shippingMethodName == _this.shippingMethodName)&&(identical(other.isFreeShipping, _this.isFreeShipping) || other.isFreeShipping == _this.isFreeShipping)&&(identical(other.shippingQuote, _this.shippingQuote) || other.shippingQuote == _this.shippingQuote)&&(identical(other.shippingQuoteExpiresAt, _this.shippingQuoteExpiresAt) || other.shippingQuoteExpiresAt == _this.shippingQuoteExpiresAt)&&(identical(other.paymentMethodName, _this.paymentMethodName) || other.paymentMethodName == _this.paymentMethodName)&&(identical(other.customerNote, _this.customerNote) || other.customerNote == _this.customerNote)&&const DeepCollectionEquality().equals(other.notes, _this.notes)&&(identical(other.isCancellable, _this.isCancellable) || other.isCancellable == _this.isCancellable)&&(identical(other.isInvoiceAvailable, _this.isInvoiceAvailable) || other.isInvoiceAvailable == _this.isInvoiceAvailable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Order;
  return Object.hashAll([runtimeType,_this.orderId,_this.customOrderNumber,_this.createdOn,_this.status,_this.statusName,const DeepCollectionEquality().hash(_this.statusHistory),_this.orderStatus,_this.paymentStatus,_this.shippingStatus,_this.totals,_this.formattedSubTotal,_this.subTotalDiscount,_this.formattedSubTotalDiscount,_this.formattedShipping,_this.paymentMethodAdditionalFee,_this.formattedPaymentMethodAdditionalFee,_this.discount,_this.formattedDiscount,_this.orderTotal,_this.formattedOrderTotal,const DeepCollectionEquality().hash(_this.discounts),const DeepCollectionEquality().hash(_this.items),_this.shippingAddress,_this.billingAddress,_this.shippingMethodName,_this.isFreeShipping,_this.shippingQuote,_this.shippingQuoteExpiresAt,_this.paymentMethodName,_this.customerNote,const DeepCollectionEquality().hash(_this.notes),_this.isCancellable,_this.isInvoiceAvailable]);
}

@override
String toString() {
  final _this = this as Order;
  return 'Order(orderId: ${_this.orderId}, customOrderNumber: ${_this.customOrderNumber}, createdOn: ${_this.createdOn}, status: ${_this.status}, statusName: ${_this.statusName}, statusHistory: ${_this.statusHistory}, orderStatus: ${_this.orderStatus}, paymentStatus: ${_this.paymentStatus}, shippingStatus: ${_this.shippingStatus}, totals: ${_this.totals}, formattedSubTotal: ${_this.formattedSubTotal}, subTotalDiscount: ${_this.subTotalDiscount}, formattedSubTotalDiscount: ${_this.formattedSubTotalDiscount}, formattedShipping: ${_this.formattedShipping}, paymentMethodAdditionalFee: ${_this.paymentMethodAdditionalFee}, formattedPaymentMethodAdditionalFee: ${_this.formattedPaymentMethodAdditionalFee}, discount: ${_this.discount}, formattedDiscount: ${_this.formattedDiscount}, orderTotal: ${_this.orderTotal}, formattedOrderTotal: ${_this.formattedOrderTotal}, discounts: ${_this.discounts}, items: ${_this.items}, shippingAddress: ${_this.shippingAddress}, billingAddress: ${_this.billingAddress}, shippingMethodName: ${_this.shippingMethodName}, isFreeShipping: ${_this.isFreeShipping}, shippingQuote: ${_this.shippingQuote}, shippingQuoteExpiresAt: ${_this.shippingQuoteExpiresAt}, paymentMethodName: ${_this.paymentMethodName}, customerNote: ${_this.customerNote}, notes: ${_this.notes}, isCancellable: ${_this.isCancellable}, isInvoiceAvailable: ${_this.isInvoiceAvailable})';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
 int? orderId, String? customOrderNumber, DateTime? createdOn, String? status, String? statusName, List<OrderStatusStep> statusHistory, String? orderStatus, String? paymentStatus, String? shippingStatus, OrderTotals? totals, String? formattedSubTotal, num? subTotalDiscount, String? formattedSubTotalDiscount, String? formattedShipping, num? paymentMethodAdditionalFee, String? formattedPaymentMethodAdditionalFee, num? discount, String? formattedDiscount, num orderTotal, String? formattedOrderTotal, List<OrderDiscount> discounts, List<OrderItem> items, Address? shippingAddress, Address? billingAddress, String? shippingMethodName, bool isFreeShipping, String? shippingQuote, DateTime? shippingQuoteExpiresAt, String? paymentMethodName, String? customerNote, List<OrderNote> notes, bool isCancellable, bool isInvoiceAvailable
});


$OrderTotalsCopyWith<$Res>? get totals;$AddressCopyWith<$Res>? get shippingAddress;$AddressCopyWith<$Res>? get billingAddress;

}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = freezed,Object? customOrderNumber = freezed,Object? createdOn = freezed,Object? status = freezed,Object? statusName = freezed,Object? statusHistory = null,Object? orderStatus = freezed,Object? paymentStatus = freezed,Object? shippingStatus = freezed,Object? totals = freezed,Object? formattedSubTotal = freezed,Object? subTotalDiscount = freezed,Object? formattedSubTotalDiscount = freezed,Object? formattedShipping = freezed,Object? paymentMethodAdditionalFee = freezed,Object? formattedPaymentMethodAdditionalFee = freezed,Object? discount = freezed,Object? formattedDiscount = freezed,Object? orderTotal = null,Object? formattedOrderTotal = freezed,Object? discounts = null,Object? items = null,Object? shippingAddress = freezed,Object? billingAddress = freezed,Object? shippingMethodName = freezed,Object? isFreeShipping = null,Object? shippingQuote = freezed,Object? shippingQuoteExpiresAt = freezed,Object? paymentMethodName = freezed,Object? customerNote = freezed,Object? notes = null,Object? isCancellable = null,Object? isInvoiceAvailable = null,}) {
  return _then(Order(
orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int?,customOrderNumber: freezed == customOrderNumber ? _self.customOrderNumber : customOrderNumber // ignore: cast_nullable_to_non_nullable
as String?,createdOn: freezed == createdOn ? _self.createdOn : createdOn // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusName: freezed == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String?,statusHistory: null == statusHistory ? _self.statusHistory : statusHistory // ignore: cast_nullable_to_non_nullable
as List<OrderStatusStep>,orderStatus: freezed == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as String?,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String?,shippingStatus: freezed == shippingStatus ? _self.shippingStatus : shippingStatus // ignore: cast_nullable_to_non_nullable
as String?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as OrderTotals?,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,subTotalDiscount: freezed == subTotalDiscount ? _self.subTotalDiscount : subTotalDiscount // ignore: cast_nullable_to_non_nullable
as num?,formattedSubTotalDiscount: freezed == formattedSubTotalDiscount ? _self.formattedSubTotalDiscount : formattedSubTotalDiscount // ignore: cast_nullable_to_non_nullable
as String?,formattedShipping: freezed == formattedShipping ? _self.formattedShipping : formattedShipping // ignore: cast_nullable_to_non_nullable
as String?,paymentMethodAdditionalFee: freezed == paymentMethodAdditionalFee ? _self.paymentMethodAdditionalFee : paymentMethodAdditionalFee // ignore: cast_nullable_to_non_nullable
as num?,formattedPaymentMethodAdditionalFee: freezed == formattedPaymentMethodAdditionalFee ? _self.formattedPaymentMethodAdditionalFee : formattedPaymentMethodAdditionalFee // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as num?,formattedDiscount: freezed == formattedDiscount ? _self.formattedDiscount : formattedDiscount // ignore: cast_nullable_to_non_nullable
as String?,orderTotal: null == orderTotal ? _self.orderTotal : orderTotal // ignore: cast_nullable_to_non_nullable
as num,formattedOrderTotal: freezed == formattedOrderTotal ? _self.formattedOrderTotal : formattedOrderTotal // ignore: cast_nullable_to_non_nullable
as String?,discounts: null == discounts ? _self.discounts : discounts // ignore: cast_nullable_to_non_nullable
as List<OrderDiscount>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,shippingAddress: freezed == shippingAddress ? _self.shippingAddress : shippingAddress // ignore: cast_nullable_to_non_nullable
as Address?,billingAddress: freezed == billingAddress ? _self.billingAddress : billingAddress // ignore: cast_nullable_to_non_nullable
as Address?,shippingMethodName: freezed == shippingMethodName ? _self.shippingMethodName : shippingMethodName // ignore: cast_nullable_to_non_nullable
as String?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,shippingQuote: freezed == shippingQuote ? _self.shippingQuote : shippingQuote // ignore: cast_nullable_to_non_nullable
as String?,shippingQuoteExpiresAt: freezed == shippingQuoteExpiresAt ? _self.shippingQuoteExpiresAt : shippingQuoteExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,paymentMethodName: freezed == paymentMethodName ? _self.paymentMethodName : paymentMethodName // ignore: cast_nullable_to_non_nullable
as String?,customerNote: freezed == customerNote ? _self.customerNote : customerNote // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<OrderNote>,isCancellable: null == isCancellable ? _self.isCancellable : isCancellable // ignore: cast_nullable_to_non_nullable
as bool,isInvoiceAvailable: null == isInvoiceAvailable ? _self.isInvoiceAvailable : isInvoiceAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderTotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $OrderTotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res>? get shippingAddress {
    if (_self.shippingAddress == null) {
    return null;
  }

  return $AddressCopyWith<$Res>(_self.shippingAddress!, (value) {
    return _then(_self.copyWith(shippingAddress: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res>? get billingAddress {
    if (_self.billingAddress == null) {
    return null;
  }

  return $AddressCopyWith<$Res>(_self.billingAddress!, (value) {
    return _then(_self.copyWith(billingAddress: value));
  });
}
}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? orderId,  String? customOrderNumber,  DateTime? createdOn,  String? status,  String? statusName,  List<OrderStatusStep> statusHistory,  String? orderStatus,  String? paymentStatus,  String? shippingStatus,  OrderTotals? totals,  String? formattedSubTotal,  num? subTotalDiscount,  String? formattedSubTotalDiscount,  String? formattedShipping,  num? paymentMethodAdditionalFee,  String? formattedPaymentMethodAdditionalFee,  num? discount,  String? formattedDiscount,  num orderTotal,  String? formattedOrderTotal,  List<OrderDiscount> discounts,  List<OrderItem> items,  Address? shippingAddress,  Address? billingAddress,  String? shippingMethodName,  bool isFreeShipping,  String? shippingQuote,  DateTime? shippingQuoteExpiresAt,  String? paymentMethodName,  String? customerNote,  List<OrderNote> notes,  bool isCancellable,  bool isInvoiceAvailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.orderId,_that.customOrderNumber,_that.createdOn,_that.status,_that.statusName,_that.statusHistory,_that.orderStatus,_that.paymentStatus,_that.shippingStatus,_that.totals,_that.formattedSubTotal,_that.subTotalDiscount,_that.formattedSubTotalDiscount,_that.formattedShipping,_that.paymentMethodAdditionalFee,_that.formattedPaymentMethodAdditionalFee,_that.discount,_that.formattedDiscount,_that.orderTotal,_that.formattedOrderTotal,_that.discounts,_that.items,_that.shippingAddress,_that.billingAddress,_that.shippingMethodName,_that.isFreeShipping,_that.shippingQuote,_that.shippingQuoteExpiresAt,_that.paymentMethodName,_that.customerNote,_that.notes,_that.isCancellable,_that.isInvoiceAvailable);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? orderId,  String? customOrderNumber,  DateTime? createdOn,  String? status,  String? statusName,  List<OrderStatusStep> statusHistory,  String? orderStatus,  String? paymentStatus,  String? shippingStatus,  OrderTotals? totals,  String? formattedSubTotal,  num? subTotalDiscount,  String? formattedSubTotalDiscount,  String? formattedShipping,  num? paymentMethodAdditionalFee,  String? formattedPaymentMethodAdditionalFee,  num? discount,  String? formattedDiscount,  num orderTotal,  String? formattedOrderTotal,  List<OrderDiscount> discounts,  List<OrderItem> items,  Address? shippingAddress,  Address? billingAddress,  String? shippingMethodName,  bool isFreeShipping,  String? shippingQuote,  DateTime? shippingQuoteExpiresAt,  String? paymentMethodName,  String? customerNote,  List<OrderNote> notes,  bool isCancellable,  bool isInvoiceAvailable)  $default,) {final _that = this;
switch (_that) {
case _Order():
return $default(_that.orderId,_that.customOrderNumber,_that.createdOn,_that.status,_that.statusName,_that.statusHistory,_that.orderStatus,_that.paymentStatus,_that.shippingStatus,_that.totals,_that.formattedSubTotal,_that.subTotalDiscount,_that.formattedSubTotalDiscount,_that.formattedShipping,_that.paymentMethodAdditionalFee,_that.formattedPaymentMethodAdditionalFee,_that.discount,_that.formattedDiscount,_that.orderTotal,_that.formattedOrderTotal,_that.discounts,_that.items,_that.shippingAddress,_that.billingAddress,_that.shippingMethodName,_that.isFreeShipping,_that.shippingQuote,_that.shippingQuoteExpiresAt,_that.paymentMethodName,_that.customerNote,_that.notes,_that.isCancellable,_that.isInvoiceAvailable);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? orderId,  String? customOrderNumber,  DateTime? createdOn,  String? status,  String? statusName,  List<OrderStatusStep> statusHistory,  String? orderStatus,  String? paymentStatus,  String? shippingStatus,  OrderTotals? totals,  String? formattedSubTotal,  num? subTotalDiscount,  String? formattedSubTotalDiscount,  String? formattedShipping,  num? paymentMethodAdditionalFee,  String? formattedPaymentMethodAdditionalFee,  num? discount,  String? formattedDiscount,  num orderTotal,  String? formattedOrderTotal,  List<OrderDiscount> discounts,  List<OrderItem> items,  Address? shippingAddress,  Address? billingAddress,  String? shippingMethodName,  bool isFreeShipping,  String? shippingQuote,  DateTime? shippingQuoteExpiresAt,  String? paymentMethodName,  String? customerNote,  List<OrderNote> notes,  bool isCancellable,  bool isInvoiceAvailable)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.orderId,_that.customOrderNumber,_that.createdOn,_that.status,_that.statusName,_that.statusHistory,_that.orderStatus,_that.paymentStatus,_that.shippingStatus,_that.totals,_that.formattedSubTotal,_that.subTotalDiscount,_that.formattedSubTotalDiscount,_that.formattedShipping,_that.paymentMethodAdditionalFee,_that.formattedPaymentMethodAdditionalFee,_that.discount,_that.formattedDiscount,_that.orderTotal,_that.formattedOrderTotal,_that.discounts,_that.items,_that.shippingAddress,_that.billingAddress,_that.shippingMethodName,_that.isFreeShipping,_that.shippingQuote,_that.shippingQuoteExpiresAt,_that.paymentMethodName,_that.customerNote,_that.notes,_that.isCancellable,_that.isInvoiceAvailable);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Order implements Order {
  const _Order({this.orderId, this.customOrderNumber, this.createdOn, this.status, this.statusName,  List<OrderStatusStep> statusHistory = const <OrderStatusStep>[], this.orderStatus, this.paymentStatus, this.shippingStatus, this.totals, this.formattedSubTotal, this.subTotalDiscount, this.formattedSubTotalDiscount, this.formattedShipping, this.paymentMethodAdditionalFee, this.formattedPaymentMethodAdditionalFee, this.discount, this.formattedDiscount, required this.orderTotal, this.formattedOrderTotal,  List<OrderDiscount> discounts = const <OrderDiscount>[],  List<OrderItem> items = const <OrderItem>[], this.shippingAddress, this.billingAddress, this.shippingMethodName, this.isFreeShipping = false, this.shippingQuote, this.shippingQuoteExpiresAt, this.paymentMethodName, this.customerNote,  List<OrderNote> notes = const <OrderNote>[], this.isCancellable = false, this.isInvoiceAvailable = false}): _statusHistory = statusHistory,_discounts = discounts,_items = items,_notes = notes;
  factory _Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

@override final  int? orderId;
@override final  String? customOrderNumber;
@override final  DateTime? createdOn;
@override final  String? status;
@override final  String? statusName;
 final  List<OrderStatusStep> _statusHistory;
@override@JsonKey() List<OrderStatusStep> get statusHistory {
  if (_statusHistory is EqualUnmodifiableListView) return _statusHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_statusHistory);
}

@override final  String? orderStatus;
@override final  String? paymentStatus;
@override final  String? shippingStatus;
/// The amounts as the server worked them out. Null from an older server.
@override final  OrderTotals? totals;
@override final  String? formattedSubTotal;
@override final  num? subTotalDiscount;
@override final  String? formattedSubTotalDiscount;
@override final  String? formattedShipping;
@override final  num? paymentMethodAdditionalFee;
@override final  String? formattedPaymentMethodAdditionalFee;
@override final  num? discount;
@override final  String? formattedDiscount;
@override final  num orderTotal;
@override final  String? formattedOrderTotal;
 final  List<OrderDiscount> _discounts;
@override@JsonKey() List<OrderDiscount> get discounts {
  if (_discounts is EqualUnmodifiableListView) return _discounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_discounts);
}

 final  List<OrderItem> _items;
@override@JsonKey() List<OrderItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  Address? shippingAddress;
@override final  Address? billingAddress;
@override final  String? shippingMethodName;
@override@JsonKey() final  bool isFreeShipping;
/// Only on a checkout summary: sent back to place the order.
@override final  String? shippingQuote;
@override final  DateTime? shippingQuoteExpiresAt;
@override final  String? paymentMethodName;
@override final  String? customerNote;
 final  List<OrderNote> _notes;
@override@JsonKey() List<OrderNote> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

@override@JsonKey() final  bool isCancellable;
@override@JsonKey() final  bool isInvoiceAvailable;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.customOrderNumber, customOrderNumber) || other.customOrderNumber == customOrderNumber)&&(identical(other.createdOn, createdOn) || other.createdOn == createdOn)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&const DeepCollectionEquality().equals(other.statusHistory, _statusHistory)&&(identical(other.orderStatus, orderStatus) || other.orderStatus == orderStatus)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.shippingStatus, shippingStatus) || other.shippingStatus == shippingStatus)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.formattedSubTotal, formattedSubTotal) || other.formattedSubTotal == formattedSubTotal)&&(identical(other.subTotalDiscount, subTotalDiscount) || other.subTotalDiscount == subTotalDiscount)&&(identical(other.formattedSubTotalDiscount, formattedSubTotalDiscount) || other.formattedSubTotalDiscount == formattedSubTotalDiscount)&&(identical(other.formattedShipping, formattedShipping) || other.formattedShipping == formattedShipping)&&(identical(other.paymentMethodAdditionalFee, paymentMethodAdditionalFee) || other.paymentMethodAdditionalFee == paymentMethodAdditionalFee)&&(identical(other.formattedPaymentMethodAdditionalFee, formattedPaymentMethodAdditionalFee) || other.formattedPaymentMethodAdditionalFee == formattedPaymentMethodAdditionalFee)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.formattedDiscount, formattedDiscount) || other.formattedDiscount == formattedDiscount)&&(identical(other.orderTotal, orderTotal) || other.orderTotal == orderTotal)&&(identical(other.formattedOrderTotal, formattedOrderTotal) || other.formattedOrderTotal == formattedOrderTotal)&&const DeepCollectionEquality().equals(other.discounts, _discounts)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.shippingAddress, shippingAddress) || other.shippingAddress == shippingAddress)&&(identical(other.billingAddress, billingAddress) || other.billingAddress == billingAddress)&&(identical(other.shippingMethodName, shippingMethodName) || other.shippingMethodName == shippingMethodName)&&(identical(other.isFreeShipping, isFreeShipping) || other.isFreeShipping == isFreeShipping)&&(identical(other.shippingQuote, shippingQuote) || other.shippingQuote == shippingQuote)&&(identical(other.shippingQuoteExpiresAt, shippingQuoteExpiresAt) || other.shippingQuoteExpiresAt == shippingQuoteExpiresAt)&&(identical(other.paymentMethodName, paymentMethodName) || other.paymentMethodName == paymentMethodName)&&(identical(other.customerNote, customerNote) || other.customerNote == customerNote)&&const DeepCollectionEquality().equals(other.notes, _notes)&&(identical(other.isCancellable, isCancellable) || other.isCancellable == isCancellable)&&(identical(other.isInvoiceAvailable, isInvoiceAvailable) || other.isInvoiceAvailable == isInvoiceAvailable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,orderId,customOrderNumber,createdOn,status,statusName,const DeepCollectionEquality().hash(_statusHistory),orderStatus,paymentStatus,shippingStatus,totals,formattedSubTotal,subTotalDiscount,formattedSubTotalDiscount,formattedShipping,paymentMethodAdditionalFee,formattedPaymentMethodAdditionalFee,discount,formattedDiscount,orderTotal,formattedOrderTotal,const DeepCollectionEquality().hash(_discounts),const DeepCollectionEquality().hash(_items),shippingAddress,billingAddress,shippingMethodName,isFreeShipping,shippingQuote,shippingQuoteExpiresAt,paymentMethodName,customerNote,const DeepCollectionEquality().hash(_notes),isCancellable,isInvoiceAvailable]);
}

@override
String toString() {
    return 'Order(orderId: $orderId, customOrderNumber: $customOrderNumber, createdOn: $createdOn, status: $status, statusName: $statusName, statusHistory: $statusHistory, orderStatus: $orderStatus, paymentStatus: $paymentStatus, shippingStatus: $shippingStatus, totals: $totals, formattedSubTotal: $formattedSubTotal, subTotalDiscount: $subTotalDiscount, formattedSubTotalDiscount: $formattedSubTotalDiscount, formattedShipping: $formattedShipping, paymentMethodAdditionalFee: $paymentMethodAdditionalFee, formattedPaymentMethodAdditionalFee: $formattedPaymentMethodAdditionalFee, discount: $discount, formattedDiscount: $formattedDiscount, orderTotal: $orderTotal, formattedOrderTotal: $formattedOrderTotal, discounts: $discounts, items: $items, shippingAddress: $shippingAddress, billingAddress: $billingAddress, shippingMethodName: $shippingMethodName, isFreeShipping: $isFreeShipping, shippingQuote: $shippingQuote, shippingQuoteExpiresAt: $shippingQuoteExpiresAt, paymentMethodName: $paymentMethodName, customerNote: $customerNote, notes: $notes, isCancellable: $isCancellable, isInvoiceAvailable: $isInvoiceAvailable)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
 int? orderId, String? customOrderNumber, DateTime? createdOn, String? status, String? statusName, List<OrderStatusStep> statusHistory, String? orderStatus, String? paymentStatus, String? shippingStatus, OrderTotals? totals, String? formattedSubTotal, num? subTotalDiscount, String? formattedSubTotalDiscount, String? formattedShipping, num? paymentMethodAdditionalFee, String? formattedPaymentMethodAdditionalFee, num? discount, String? formattedDiscount, num orderTotal, String? formattedOrderTotal, List<OrderDiscount> discounts, List<OrderItem> items, Address? shippingAddress, Address? billingAddress, String? shippingMethodName, bool isFreeShipping, String? shippingQuote, DateTime? shippingQuoteExpiresAt, String? paymentMethodName, String? customerNote, List<OrderNote> notes, bool isCancellable, bool isInvoiceAvailable
});


@override $OrderTotalsCopyWith<$Res>? get totals;@override $AddressCopyWith<$Res>? get shippingAddress;@override $AddressCopyWith<$Res>? get billingAddress;

}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = freezed,Object? customOrderNumber = freezed,Object? createdOn = freezed,Object? status = freezed,Object? statusName = freezed,Object? statusHistory = null,Object? orderStatus = freezed,Object? paymentStatus = freezed,Object? shippingStatus = freezed,Object? totals = freezed,Object? formattedSubTotal = freezed,Object? subTotalDiscount = freezed,Object? formattedSubTotalDiscount = freezed,Object? formattedShipping = freezed,Object? paymentMethodAdditionalFee = freezed,Object? formattedPaymentMethodAdditionalFee = freezed,Object? discount = freezed,Object? formattedDiscount = freezed,Object? orderTotal = null,Object? formattedOrderTotal = freezed,Object? discounts = null,Object? items = null,Object? shippingAddress = freezed,Object? billingAddress = freezed,Object? shippingMethodName = freezed,Object? isFreeShipping = null,Object? shippingQuote = freezed,Object? shippingQuoteExpiresAt = freezed,Object? paymentMethodName = freezed,Object? customerNote = freezed,Object? notes = null,Object? isCancellable = null,Object? isInvoiceAvailable = null,}) {
  return _then(_Order(
orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int?,customOrderNumber: freezed == customOrderNumber ? _self.customOrderNumber : customOrderNumber // ignore: cast_nullable_to_non_nullable
as String?,createdOn: freezed == createdOn ? _self.createdOn : createdOn // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusName: freezed == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String?,statusHistory: null == statusHistory ? _self._statusHistory : statusHistory // ignore: cast_nullable_to_non_nullable
as List<OrderStatusStep>,orderStatus: freezed == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as String?,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String?,shippingStatus: freezed == shippingStatus ? _self.shippingStatus : shippingStatus // ignore: cast_nullable_to_non_nullable
as String?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as OrderTotals?,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,subTotalDiscount: freezed == subTotalDiscount ? _self.subTotalDiscount : subTotalDiscount // ignore: cast_nullable_to_non_nullable
as num?,formattedSubTotalDiscount: freezed == formattedSubTotalDiscount ? _self.formattedSubTotalDiscount : formattedSubTotalDiscount // ignore: cast_nullable_to_non_nullable
as String?,formattedShipping: freezed == formattedShipping ? _self.formattedShipping : formattedShipping // ignore: cast_nullable_to_non_nullable
as String?,paymentMethodAdditionalFee: freezed == paymentMethodAdditionalFee ? _self.paymentMethodAdditionalFee : paymentMethodAdditionalFee // ignore: cast_nullable_to_non_nullable
as num?,formattedPaymentMethodAdditionalFee: freezed == formattedPaymentMethodAdditionalFee ? _self.formattedPaymentMethodAdditionalFee : formattedPaymentMethodAdditionalFee // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as num?,formattedDiscount: freezed == formattedDiscount ? _self.formattedDiscount : formattedDiscount // ignore: cast_nullable_to_non_nullable
as String?,orderTotal: null == orderTotal ? _self.orderTotal : orderTotal // ignore: cast_nullable_to_non_nullable
as num,formattedOrderTotal: freezed == formattedOrderTotal ? _self.formattedOrderTotal : formattedOrderTotal // ignore: cast_nullable_to_non_nullable
as String?,discounts: null == discounts ? _self._discounts : discounts // ignore: cast_nullable_to_non_nullable
as List<OrderDiscount>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,shippingAddress: freezed == shippingAddress ? _self.shippingAddress : shippingAddress // ignore: cast_nullable_to_non_nullable
as Address?,billingAddress: freezed == billingAddress ? _self.billingAddress : billingAddress // ignore: cast_nullable_to_non_nullable
as Address?,shippingMethodName: freezed == shippingMethodName ? _self.shippingMethodName : shippingMethodName // ignore: cast_nullable_to_non_nullable
as String?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,shippingQuote: freezed == shippingQuote ? _self.shippingQuote : shippingQuote // ignore: cast_nullable_to_non_nullable
as String?,shippingQuoteExpiresAt: freezed == shippingQuoteExpiresAt ? _self.shippingQuoteExpiresAt : shippingQuoteExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,paymentMethodName: freezed == paymentMethodName ? _self.paymentMethodName : paymentMethodName // ignore: cast_nullable_to_non_nullable
as String?,customerNote: freezed == customerNote ? _self.customerNote : customerNote // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<OrderNote>,isCancellable: null == isCancellable ? _self.isCancellable : isCancellable // ignore: cast_nullable_to_non_nullable
as bool,isInvoiceAvailable: null == isInvoiceAvailable ? _self.isInvoiceAvailable : isInvoiceAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderTotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $OrderTotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res>? get shippingAddress {
    if (_self.shippingAddress == null) {
    return null;
  }

  return $AddressCopyWith<$Res>(_self.shippingAddress!, (value) {
    return _then(_self.copyWith(shippingAddress: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res>? get billingAddress {
    if (_self.billingAddress == null) {
    return null;
  }

  return $AddressCopyWith<$Res>(_self.billingAddress!, (value) {
    return _then(_self.copyWith(billingAddress: value));
  });
}
}


/// @nodoc
mixin _$OrderStatusStep {

 String get status; String get statusName; DateTime? get date; bool get isCompleted;
/// Create a copy of OrderStatusStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderStatusStepCopyWith<OrderStatusStep> get copyWith => _$OrderStatusStepCopyWithImpl<OrderStatusStep>(this as OrderStatusStep, _$identity);

  /// Serializes this OrderStatusStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderStatusStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatusStep&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderStatusStep;
  return Object.hash(runtimeType,_this.status,_this.statusName,_this.date,_this.isCompleted);
}

@override
String toString() {
  final _this = this as OrderStatusStep;
  return 'OrderStatusStep(status: ${_this.status}, statusName: ${_this.statusName}, date: ${_this.date}, isCompleted: ${_this.isCompleted})';
}


}

/// @nodoc
abstract mixin class $OrderStatusStepCopyWith<$Res>  {
  factory $OrderStatusStepCopyWith(OrderStatusStep value, $Res Function(OrderStatusStep) _then) = _$OrderStatusStepCopyWithImpl;
@useResult
$Res call({
 String status, String statusName, DateTime? date, bool isCompleted
});




}
/// @nodoc
class _$OrderStatusStepCopyWithImpl<$Res>
    implements $OrderStatusStepCopyWith<$Res> {
  _$OrderStatusStepCopyWithImpl(this._self, this._then);

  final OrderStatusStep _self;
  final $Res Function(OrderStatusStep) _then;

/// Create a copy of OrderStatusStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? statusName = null,Object? date = freezed,Object? isCompleted = null,}) {
  return _then(OrderStatusStep(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderStatusStep].
extension OrderStatusStepPatterns on OrderStatusStep {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderStatusStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderStatusStep() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderStatusStep value)  $default,){
final _that = this;
switch (_that) {
case _OrderStatusStep():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderStatusStep value)?  $default,){
final _that = this;
switch (_that) {
case _OrderStatusStep() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String statusName,  DateTime? date,  bool isCompleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderStatusStep() when $default != null:
return $default(_that.status,_that.statusName,_that.date,_that.isCompleted);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String statusName,  DateTime? date,  bool isCompleted)  $default,) {final _that = this;
switch (_that) {
case _OrderStatusStep():
return $default(_that.status,_that.statusName,_that.date,_that.isCompleted);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String statusName,  DateTime? date,  bool isCompleted)?  $default,) {final _that = this;
switch (_that) {
case _OrderStatusStep() when $default != null:
return $default(_that.status,_that.statusName,_that.date,_that.isCompleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderStatusStep implements OrderStatusStep {
  const _OrderStatusStep({required this.status, required this.statusName, this.date, this.isCompleted = false});
  factory _OrderStatusStep.fromJson(Map<String, dynamic> json) => _$OrderStatusStepFromJson(json);

@override final  String status;
@override final  String statusName;
@override final  DateTime? date;
@override@JsonKey() final  bool isCompleted;

/// Create a copy of OrderStatusStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderStatusStepCopyWith<_OrderStatusStep> get copyWith => __$OrderStatusStepCopyWithImpl<_OrderStatusStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderStatusStepToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderStatusStep&&(identical(other.status, status) || other.status == status)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&(identical(other.date, date) || other.date == date)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,statusName,date,isCompleted);
}

@override
String toString() {
    return 'OrderStatusStep(status: $status, statusName: $statusName, date: $date, isCompleted: $isCompleted)';
}


}

/// @nodoc
abstract mixin class _$OrderStatusStepCopyWith<$Res> implements $OrderStatusStepCopyWith<$Res> {
  factory _$OrderStatusStepCopyWith(_OrderStatusStep value, $Res Function(_OrderStatusStep) _then) = __$OrderStatusStepCopyWithImpl;
@override @useResult
$Res call({
 String status, String statusName, DateTime? date, bool isCompleted
});




}
/// @nodoc
class __$OrderStatusStepCopyWithImpl<$Res>
    implements _$OrderStatusStepCopyWith<$Res> {
  __$OrderStatusStepCopyWithImpl(this._self, this._then);

  final _OrderStatusStep _self;
  final $Res Function(_OrderStatusStep) _then;

/// Create a copy of OrderStatusStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? statusName = null,Object? date = freezed,Object? isCompleted = null,}) {
  return _then(_OrderStatusStep(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$OrderItem {

 int? get variantId; int? get catalogProductId; String? get variantTitle; String? get sku; String? get productSeName; String get productName; String? get pictureUrl; String? get attributeInfo; int get quantity; String? get formattedUnitPrice; String? get formattedSubTotal;
/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemCopyWith<OrderItem> get copyWith => _$OrderItemCopyWithImpl<OrderItem>(this as OrderItem, _$identity);

  /// Serializes this OrderItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItem&&(identical(other.variantId, _this.variantId) || other.variantId == _this.variantId)&&(identical(other.catalogProductId, _this.catalogProductId) || other.catalogProductId == _this.catalogProductId)&&(identical(other.variantTitle, _this.variantTitle) || other.variantTitle == _this.variantTitle)&&(identical(other.sku, _this.sku) || other.sku == _this.sku)&&(identical(other.productSeName, _this.productSeName) || other.productSeName == _this.productSeName)&&(identical(other.productName, _this.productName) || other.productName == _this.productName)&&(identical(other.pictureUrl, _this.pictureUrl) || other.pictureUrl == _this.pictureUrl)&&(identical(other.attributeInfo, _this.attributeInfo) || other.attributeInfo == _this.attributeInfo)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.formattedUnitPrice, _this.formattedUnitPrice) || other.formattedUnitPrice == _this.formattedUnitPrice)&&(identical(other.formattedSubTotal, _this.formattedSubTotal) || other.formattedSubTotal == _this.formattedSubTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderItem;
  return Object.hash(runtimeType,_this.variantId,_this.catalogProductId,_this.variantTitle,_this.sku,_this.productSeName,_this.productName,_this.pictureUrl,_this.attributeInfo,_this.quantity,_this.formattedUnitPrice,_this.formattedSubTotal);
}

@override
String toString() {
  final _this = this as OrderItem;
  return 'OrderItem(variantId: ${_this.variantId}, catalogProductId: ${_this.catalogProductId}, variantTitle: ${_this.variantTitle}, sku: ${_this.sku}, productSeName: ${_this.productSeName}, productName: ${_this.productName}, pictureUrl: ${_this.pictureUrl}, attributeInfo: ${_this.attributeInfo}, quantity: ${_this.quantity}, formattedUnitPrice: ${_this.formattedUnitPrice}, formattedSubTotal: ${_this.formattedSubTotal})';
}


}

/// @nodoc
abstract mixin class $OrderItemCopyWith<$Res>  {
  factory $OrderItemCopyWith(OrderItem value, $Res Function(OrderItem) _then) = _$OrderItemCopyWithImpl;
@useResult
$Res call({
 int? variantId, int? catalogProductId, String? variantTitle, String? sku, String? productSeName, String productName, String? pictureUrl, String? attributeInfo, int quantity, String? formattedUnitPrice, String? formattedSubTotal
});




}
/// @nodoc
class _$OrderItemCopyWithImpl<$Res>
    implements $OrderItemCopyWith<$Res> {
  _$OrderItemCopyWithImpl(this._self, this._then);

  final OrderItem _self;
  final $Res Function(OrderItem) _then;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? variantId = freezed,Object? catalogProductId = freezed,Object? variantTitle = freezed,Object? sku = freezed,Object? productSeName = freezed,Object? productName = null,Object? pictureUrl = freezed,Object? attributeInfo = freezed,Object? quantity = null,Object? formattedUnitPrice = freezed,Object? formattedSubTotal = freezed,}) {
  return _then(OrderItem(
variantId: freezed == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int?,catalogProductId: freezed == catalogProductId ? _self.catalogProductId : catalogProductId // ignore: cast_nullable_to_non_nullable
as int?,variantTitle: freezed == variantTitle ? _self.variantTitle : variantTitle // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,productSeName: freezed == productSeName ? _self.productSeName : productSeName // ignore: cast_nullable_to_non_nullable
as String?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,pictureUrl: freezed == pictureUrl ? _self.pictureUrl : pictureUrl // ignore: cast_nullable_to_non_nullable
as String?,attributeInfo: freezed == attributeInfo ? _self.attributeInfo : attributeInfo // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,formattedUnitPrice: freezed == formattedUnitPrice ? _self.formattedUnitPrice : formattedUnitPrice // ignore: cast_nullable_to_non_nullable
as String?,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItem].
extension OrderItemPatterns on OrderItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItem value)  $default,){
final _that = this;
switch (_that) {
case _OrderItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItem value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? variantId,  int? catalogProductId,  String? variantTitle,  String? sku,  String? productSeName,  String productName,  String? pictureUrl,  String? attributeInfo,  int quantity,  String? formattedUnitPrice,  String? formattedSubTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that.variantId,_that.catalogProductId,_that.variantTitle,_that.sku,_that.productSeName,_that.productName,_that.pictureUrl,_that.attributeInfo,_that.quantity,_that.formattedUnitPrice,_that.formattedSubTotal);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? variantId,  int? catalogProductId,  String? variantTitle,  String? sku,  String? productSeName,  String productName,  String? pictureUrl,  String? attributeInfo,  int quantity,  String? formattedUnitPrice,  String? formattedSubTotal)  $default,) {final _that = this;
switch (_that) {
case _OrderItem():
return $default(_that.variantId,_that.catalogProductId,_that.variantTitle,_that.sku,_that.productSeName,_that.productName,_that.pictureUrl,_that.attributeInfo,_that.quantity,_that.formattedUnitPrice,_that.formattedSubTotal);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? variantId,  int? catalogProductId,  String? variantTitle,  String? sku,  String? productSeName,  String productName,  String? pictureUrl,  String? attributeInfo,  int quantity,  String? formattedUnitPrice,  String? formattedSubTotal)?  $default,) {final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that.variantId,_that.catalogProductId,_that.variantTitle,_that.sku,_that.productSeName,_that.productName,_that.pictureUrl,_that.attributeInfo,_that.quantity,_that.formattedUnitPrice,_that.formattedSubTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItem implements OrderItem {
  const _OrderItem({this.variantId, this.catalogProductId, this.variantTitle, this.sku, this.productSeName, required this.productName, this.pictureUrl, this.attributeInfo, this.quantity = 1, this.formattedUnitPrice, this.formattedSubTotal});
  factory _OrderItem.fromJson(Map<String, dynamic> json) => _$OrderItemFromJson(json);

@override final  int? variantId;
@override final  int? catalogProductId;
@override final  String? variantTitle;
@override final  String? sku;
@override final  String? productSeName;
@override final  String productName;
@override final  String? pictureUrl;
@override final  String? attributeInfo;
@override@JsonKey() final  int quantity;
@override final  String? formattedUnitPrice;
@override final  String? formattedSubTotal;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemCopyWith<_OrderItem> get copyWith => __$OrderItemCopyWithImpl<_OrderItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItem&&(identical(other.variantId, variantId) || other.variantId == variantId)&&(identical(other.catalogProductId, catalogProductId) || other.catalogProductId == catalogProductId)&&(identical(other.variantTitle, variantTitle) || other.variantTitle == variantTitle)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.productSeName, productSeName) || other.productSeName == productSeName)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.pictureUrl, pictureUrl) || other.pictureUrl == pictureUrl)&&(identical(other.attributeInfo, attributeInfo) || other.attributeInfo == attributeInfo)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.formattedUnitPrice, formattedUnitPrice) || other.formattedUnitPrice == formattedUnitPrice)&&(identical(other.formattedSubTotal, formattedSubTotal) || other.formattedSubTotal == formattedSubTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,variantId,catalogProductId,variantTitle,sku,productSeName,productName,pictureUrl,attributeInfo,quantity,formattedUnitPrice,formattedSubTotal);
}

@override
String toString() {
    return 'OrderItem(variantId: $variantId, catalogProductId: $catalogProductId, variantTitle: $variantTitle, sku: $sku, productSeName: $productSeName, productName: $productName, pictureUrl: $pictureUrl, attributeInfo: $attributeInfo, quantity: $quantity, formattedUnitPrice: $formattedUnitPrice, formattedSubTotal: $formattedSubTotal)';
}


}

/// @nodoc
abstract mixin class _$OrderItemCopyWith<$Res> implements $OrderItemCopyWith<$Res> {
  factory _$OrderItemCopyWith(_OrderItem value, $Res Function(_OrderItem) _then) = __$OrderItemCopyWithImpl;
@override @useResult
$Res call({
 int? variantId, int? catalogProductId, String? variantTitle, String? sku, String? productSeName, String productName, String? pictureUrl, String? attributeInfo, int quantity, String? formattedUnitPrice, String? formattedSubTotal
});




}
/// @nodoc
class __$OrderItemCopyWithImpl<$Res>
    implements _$OrderItemCopyWith<$Res> {
  __$OrderItemCopyWithImpl(this._self, this._then);

  final _OrderItem _self;
  final $Res Function(_OrderItem) _then;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? variantId = freezed,Object? catalogProductId = freezed,Object? variantTitle = freezed,Object? sku = freezed,Object? productSeName = freezed,Object? productName = null,Object? pictureUrl = freezed,Object? attributeInfo = freezed,Object? quantity = null,Object? formattedUnitPrice = freezed,Object? formattedSubTotal = freezed,}) {
  return _then(_OrderItem(
variantId: freezed == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int?,catalogProductId: freezed == catalogProductId ? _self.catalogProductId : catalogProductId // ignore: cast_nullable_to_non_nullable
as int?,variantTitle: freezed == variantTitle ? _self.variantTitle : variantTitle // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,productSeName: freezed == productSeName ? _self.productSeName : productSeName // ignore: cast_nullable_to_non_nullable
as String?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,pictureUrl: freezed == pictureUrl ? _self.pictureUrl : pictureUrl // ignore: cast_nullable_to_non_nullable
as String?,attributeInfo: freezed == attributeInfo ? _self.attributeInfo : attributeInfo // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,formattedUnitPrice: freezed == formattedUnitPrice ? _self.formattedUnitPrice : formattedUnitPrice // ignore: cast_nullable_to_non_nullable
as String?,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrderDiscount {

 String? get name; String? get couponCode; String? get formattedAmount;
/// Create a copy of OrderDiscount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDiscountCopyWith<OrderDiscount> get copyWith => _$OrderDiscountCopyWithImpl<OrderDiscount>(this as OrderDiscount, _$identity);

  /// Serializes this OrderDiscount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderDiscount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDiscount&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&(identical(other.formattedAmount, _this.formattedAmount) || other.formattedAmount == _this.formattedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderDiscount;
  return Object.hash(runtimeType,_this.name,_this.couponCode,_this.formattedAmount);
}

@override
String toString() {
  final _this = this as OrderDiscount;
  return 'OrderDiscount(name: ${_this.name}, couponCode: ${_this.couponCode}, formattedAmount: ${_this.formattedAmount})';
}


}

/// @nodoc
abstract mixin class $OrderDiscountCopyWith<$Res>  {
  factory $OrderDiscountCopyWith(OrderDiscount value, $Res Function(OrderDiscount) _then) = _$OrderDiscountCopyWithImpl;
@useResult
$Res call({
 String? name, String? couponCode, String? formattedAmount
});




}
/// @nodoc
class _$OrderDiscountCopyWithImpl<$Res>
    implements $OrderDiscountCopyWith<$Res> {
  _$OrderDiscountCopyWithImpl(this._self, this._then);

  final OrderDiscount _self;
  final $Res Function(OrderDiscount) _then;

/// Create a copy of OrderDiscount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? couponCode = freezed,Object? formattedAmount = freezed,}) {
  return _then(OrderDiscount(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,formattedAmount: freezed == formattedAmount ? _self.formattedAmount : formattedAmount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderDiscount].
extension OrderDiscountPatterns on OrderDiscount {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDiscount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDiscount() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDiscount value)  $default,){
final _that = this;
switch (_that) {
case _OrderDiscount():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDiscount value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDiscount() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? couponCode,  String? formattedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDiscount() when $default != null:
return $default(_that.name,_that.couponCode,_that.formattedAmount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? couponCode,  String? formattedAmount)  $default,) {final _that = this;
switch (_that) {
case _OrderDiscount():
return $default(_that.name,_that.couponCode,_that.formattedAmount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? couponCode,  String? formattedAmount)?  $default,) {final _that = this;
switch (_that) {
case _OrderDiscount() when $default != null:
return $default(_that.name,_that.couponCode,_that.formattedAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderDiscount implements OrderDiscount {
  const _OrderDiscount({this.name, this.couponCode, this.formattedAmount});
  factory _OrderDiscount.fromJson(Map<String, dynamic> json) => _$OrderDiscountFromJson(json);

@override final  String? name;
@override final  String? couponCode;
@override final  String? formattedAmount;

/// Create a copy of OrderDiscount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDiscountCopyWith<_OrderDiscount> get copyWith => __$OrderDiscountCopyWithImpl<_OrderDiscount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDiscountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDiscount&&(identical(other.name, name) || other.name == name)&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&(identical(other.formattedAmount, formattedAmount) || other.formattedAmount == formattedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,couponCode,formattedAmount);
}

@override
String toString() {
    return 'OrderDiscount(name: $name, couponCode: $couponCode, formattedAmount: $formattedAmount)';
}


}

/// @nodoc
abstract mixin class _$OrderDiscountCopyWith<$Res> implements $OrderDiscountCopyWith<$Res> {
  factory _$OrderDiscountCopyWith(_OrderDiscount value, $Res Function(_OrderDiscount) _then) = __$OrderDiscountCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? couponCode, String? formattedAmount
});




}
/// @nodoc
class __$OrderDiscountCopyWithImpl<$Res>
    implements _$OrderDiscountCopyWith<$Res> {
  __$OrderDiscountCopyWithImpl(this._self, this._then);

  final _OrderDiscount _self;
  final $Res Function(_OrderDiscount) _then;

/// Create a copy of OrderDiscount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? couponCode = freezed,Object? formattedAmount = freezed,}) {
  return _then(_OrderDiscount(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,formattedAmount: freezed == formattedAmount ? _self.formattedAmount : formattedAmount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrderNote {

 String get note; DateTime? get createdOn;
/// Create a copy of OrderNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderNoteCopyWith<OrderNote> get copyWith => _$OrderNoteCopyWithImpl<OrderNote>(this as OrderNote, _$identity);

  /// Serializes this OrderNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderNote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderNote&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdOn, _this.createdOn) || other.createdOn == _this.createdOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderNote;
  return Object.hash(runtimeType,_this.note,_this.createdOn);
}

@override
String toString() {
  final _this = this as OrderNote;
  return 'OrderNote(note: ${_this.note}, createdOn: ${_this.createdOn})';
}


}

/// @nodoc
abstract mixin class $OrderNoteCopyWith<$Res>  {
  factory $OrderNoteCopyWith(OrderNote value, $Res Function(OrderNote) _then) = _$OrderNoteCopyWithImpl;
@useResult
$Res call({
 String note, DateTime? createdOn
});




}
/// @nodoc
class _$OrderNoteCopyWithImpl<$Res>
    implements $OrderNoteCopyWith<$Res> {
  _$OrderNoteCopyWithImpl(this._self, this._then);

  final OrderNote _self;
  final $Res Function(OrderNote) _then;

/// Create a copy of OrderNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? note = null,Object? createdOn = freezed,}) {
  return _then(OrderNote(
note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdOn: freezed == createdOn ? _self.createdOn : createdOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderNote].
extension OrderNotePatterns on OrderNote {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderNote() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderNote value)  $default,){
final _that = this;
switch (_that) {
case _OrderNote():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderNote value)?  $default,){
final _that = this;
switch (_that) {
case _OrderNote() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String note,  DateTime? createdOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderNote() when $default != null:
return $default(_that.note,_that.createdOn);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String note,  DateTime? createdOn)  $default,) {final _that = this;
switch (_that) {
case _OrderNote():
return $default(_that.note,_that.createdOn);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String note,  DateTime? createdOn)?  $default,) {final _that = this;
switch (_that) {
case _OrderNote() when $default != null:
return $default(_that.note,_that.createdOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderNote implements OrderNote {
  const _OrderNote({required this.note, this.createdOn});
  factory _OrderNote.fromJson(Map<String, dynamic> json) => _$OrderNoteFromJson(json);

@override final  String note;
@override final  DateTime? createdOn;

/// Create a copy of OrderNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderNoteCopyWith<_OrderNote> get copyWith => __$OrderNoteCopyWithImpl<_OrderNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderNoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderNote&&(identical(other.note, note) || other.note == note)&&(identical(other.createdOn, createdOn) || other.createdOn == createdOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,note,createdOn);
}

@override
String toString() {
    return 'OrderNote(note: $note, createdOn: $createdOn)';
}


}

/// @nodoc
abstract mixin class _$OrderNoteCopyWith<$Res> implements $OrderNoteCopyWith<$Res> {
  factory _$OrderNoteCopyWith(_OrderNote value, $Res Function(_OrderNote) _then) = __$OrderNoteCopyWithImpl;
@override @useResult
$Res call({
 String note, DateTime? createdOn
});




}
/// @nodoc
class __$OrderNoteCopyWithImpl<$Res>
    implements _$OrderNoteCopyWith<$Res> {
  __$OrderNoteCopyWithImpl(this._self, this._then);

  final _OrderNote _self;
  final $Res Function(_OrderNote) _then;

/// Create a copy of OrderNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? note = null,Object? createdOn = freezed,}) {
  return _then(_OrderNote(
note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdOn: freezed == createdOn ? _self.createdOn : createdOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
