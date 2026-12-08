// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderHistory {

 List<OrderEntry> get orders; int get pageNumber; int get totalPages;
/// Create a copy of OrderHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderHistoryCopyWith<OrderHistory> get copyWith => _$OrderHistoryCopyWithImpl<OrderHistory>(this as OrderHistory, _$identity);

  /// Serializes this OrderHistory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderHistory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderHistory&&const DeepCollectionEquality().equals(other.orders, _this.orders)&&(identical(other.pageNumber, _this.pageNumber) || other.pageNumber == _this.pageNumber)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderHistory;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.orders),_this.pageNumber,_this.totalPages);
}

@override
String toString() {
  final _this = this as OrderHistory;
  return 'OrderHistory(orders: ${_this.orders}, pageNumber: ${_this.pageNumber}, totalPages: ${_this.totalPages})';
}


}

/// @nodoc
abstract mixin class $OrderHistoryCopyWith<$Res>  {
  factory $OrderHistoryCopyWith(OrderHistory value, $Res Function(OrderHistory) _then) = _$OrderHistoryCopyWithImpl;
@useResult
$Res call({
 List<OrderEntry> orders, int pageNumber, int totalPages
});




}
/// @nodoc
class _$OrderHistoryCopyWithImpl<$Res>
    implements $OrderHistoryCopyWith<$Res> {
  _$OrderHistoryCopyWithImpl(this._self, this._then);

  final OrderHistory _self;
  final $Res Function(OrderHistory) _then;

/// Create a copy of OrderHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orders = null,Object? pageNumber = null,Object? totalPages = null,}) {
  return _then(OrderHistory(
orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<OrderEntry>,pageNumber: null == pageNumber ? _self.pageNumber : pageNumber // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderHistory].
extension OrderHistoryPatterns on OrderHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderHistory value)  $default,){
final _that = this;
switch (_that) {
case _OrderHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderHistory value)?  $default,){
final _that = this;
switch (_that) {
case _OrderHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<OrderEntry> orders,  int pageNumber,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderHistory() when $default != null:
return $default(_that.orders,_that.pageNumber,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<OrderEntry> orders,  int pageNumber,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _OrderHistory():
return $default(_that.orders,_that.pageNumber,_that.totalPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<OrderEntry> orders,  int pageNumber,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _OrderHistory() when $default != null:
return $default(_that.orders,_that.pageNumber,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderHistory extends OrderHistory {
  const _OrderHistory({ List<OrderEntry> orders = const <OrderEntry>[], this.pageNumber = 1, this.totalPages = 0}): _orders = orders,super._();
  factory _OrderHistory.fromJson(Map<String, dynamic> json) => _$OrderHistoryFromJson(json);

 final  List<OrderEntry> _orders;
@override@JsonKey() List<OrderEntry> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

@override@JsonKey() final  int pageNumber;
@override@JsonKey() final  int totalPages;

/// Create a copy of OrderHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderHistoryCopyWith<_OrderHistory> get copyWith => __$OrderHistoryCopyWithImpl<_OrderHistory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderHistoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderHistory&&const DeepCollectionEquality().equals(other.orders, _orders)&&(identical(other.pageNumber, pageNumber) || other.pageNumber == pageNumber)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders),pageNumber,totalPages);
}

@override
String toString() {
    return 'OrderHistory(orders: $orders, pageNumber: $pageNumber, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$OrderHistoryCopyWith<$Res> implements $OrderHistoryCopyWith<$Res> {
  factory _$OrderHistoryCopyWith(_OrderHistory value, $Res Function(_OrderHistory) _then) = __$OrderHistoryCopyWithImpl;
@override @useResult
$Res call({
 List<OrderEntry> orders, int pageNumber, int totalPages
});




}
/// @nodoc
class __$OrderHistoryCopyWithImpl<$Res>
    implements _$OrderHistoryCopyWith<$Res> {
  __$OrderHistoryCopyWithImpl(this._self, this._then);

  final _OrderHistory _self;
  final $Res Function(_OrderHistory) _then;

/// Create a copy of OrderHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orders = null,Object? pageNumber = null,Object? totalPages = null,}) {
  return _then(_OrderHistory(
orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<OrderEntry>,pageNumber: null == pageNumber ? _self.pageNumber : pageNumber // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OrderEntry {

 int get orderId; String? get customOrderNumber; DateTime? get createdOn; String? get status; String? get statusName; String? get paymentMethodName; String? get orderStatus; String? get shippingStatus; int get itemCount; String? get formattedOrderTotal;
/// Create a copy of OrderEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderEntryCopyWith<OrderEntry> get copyWith => _$OrderEntryCopyWithImpl<OrderEntry>(this as OrderEntry, _$identity);

  /// Serializes this OrderEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderEntry&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.customOrderNumber, _this.customOrderNumber) || other.customOrderNumber == _this.customOrderNumber)&&(identical(other.createdOn, _this.createdOn) || other.createdOn == _this.createdOn)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&(identical(other.paymentMethodName, _this.paymentMethodName) || other.paymentMethodName == _this.paymentMethodName)&&(identical(other.orderStatus, _this.orderStatus) || other.orderStatus == _this.orderStatus)&&(identical(other.shippingStatus, _this.shippingStatus) || other.shippingStatus == _this.shippingStatus)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&(identical(other.formattedOrderTotal, _this.formattedOrderTotal) || other.formattedOrderTotal == _this.formattedOrderTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderEntry;
  return Object.hash(runtimeType,_this.orderId,_this.customOrderNumber,_this.createdOn,_this.status,_this.statusName,_this.paymentMethodName,_this.orderStatus,_this.shippingStatus,_this.itemCount,_this.formattedOrderTotal);
}

@override
String toString() {
  final _this = this as OrderEntry;
  return 'OrderEntry(orderId: ${_this.orderId}, customOrderNumber: ${_this.customOrderNumber}, createdOn: ${_this.createdOn}, status: ${_this.status}, statusName: ${_this.statusName}, paymentMethodName: ${_this.paymentMethodName}, orderStatus: ${_this.orderStatus}, shippingStatus: ${_this.shippingStatus}, itemCount: ${_this.itemCount}, formattedOrderTotal: ${_this.formattedOrderTotal})';
}


}

/// @nodoc
abstract mixin class $OrderEntryCopyWith<$Res>  {
  factory $OrderEntryCopyWith(OrderEntry value, $Res Function(OrderEntry) _then) = _$OrderEntryCopyWithImpl;
@useResult
$Res call({
 int orderId, String? customOrderNumber, DateTime? createdOn, String? status, String? statusName, String? paymentMethodName, String? orderStatus, String? shippingStatus, int itemCount, String? formattedOrderTotal
});




}
/// @nodoc
class _$OrderEntryCopyWithImpl<$Res>
    implements $OrderEntryCopyWith<$Res> {
  _$OrderEntryCopyWithImpl(this._self, this._then);

  final OrderEntry _self;
  final $Res Function(OrderEntry) _then;

/// Create a copy of OrderEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? customOrderNumber = freezed,Object? createdOn = freezed,Object? status = freezed,Object? statusName = freezed,Object? paymentMethodName = freezed,Object? orderStatus = freezed,Object? shippingStatus = freezed,Object? itemCount = null,Object? formattedOrderTotal = freezed,}) {
  return _then(OrderEntry(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,customOrderNumber: freezed == customOrderNumber ? _self.customOrderNumber : customOrderNumber // ignore: cast_nullable_to_non_nullable
as String?,createdOn: freezed == createdOn ? _self.createdOn : createdOn // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusName: freezed == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String?,paymentMethodName: freezed == paymentMethodName ? _self.paymentMethodName : paymentMethodName // ignore: cast_nullable_to_non_nullable
as String?,orderStatus: freezed == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as String?,shippingStatus: freezed == shippingStatus ? _self.shippingStatus : shippingStatus // ignore: cast_nullable_to_non_nullable
as String?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,formattedOrderTotal: freezed == formattedOrderTotal ? _self.formattedOrderTotal : formattedOrderTotal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderEntry].
extension OrderEntryPatterns on OrderEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderEntry value)  $default,){
final _that = this;
switch (_that) {
case _OrderEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderEntry value)?  $default,){
final _that = this;
switch (_that) {
case _OrderEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderId,  String? customOrderNumber,  DateTime? createdOn,  String? status,  String? statusName,  String? paymentMethodName,  String? orderStatus,  String? shippingStatus,  int itemCount,  String? formattedOrderTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderEntry() when $default != null:
return $default(_that.orderId,_that.customOrderNumber,_that.createdOn,_that.status,_that.statusName,_that.paymentMethodName,_that.orderStatus,_that.shippingStatus,_that.itemCount,_that.formattedOrderTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderId,  String? customOrderNumber,  DateTime? createdOn,  String? status,  String? statusName,  String? paymentMethodName,  String? orderStatus,  String? shippingStatus,  int itemCount,  String? formattedOrderTotal)  $default,) {final _that = this;
switch (_that) {
case _OrderEntry():
return $default(_that.orderId,_that.customOrderNumber,_that.createdOn,_that.status,_that.statusName,_that.paymentMethodName,_that.orderStatus,_that.shippingStatus,_that.itemCount,_that.formattedOrderTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderId,  String? customOrderNumber,  DateTime? createdOn,  String? status,  String? statusName,  String? paymentMethodName,  String? orderStatus,  String? shippingStatus,  int itemCount,  String? formattedOrderTotal)?  $default,) {final _that = this;
switch (_that) {
case _OrderEntry() when $default != null:
return $default(_that.orderId,_that.customOrderNumber,_that.createdOn,_that.status,_that.statusName,_that.paymentMethodName,_that.orderStatus,_that.shippingStatus,_that.itemCount,_that.formattedOrderTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderEntry implements OrderEntry {
  const _OrderEntry({required this.orderId, this.customOrderNumber, this.createdOn, this.status, this.statusName, this.paymentMethodName, this.orderStatus, this.shippingStatus, this.itemCount = 0, this.formattedOrderTotal});
  factory _OrderEntry.fromJson(Map<String, dynamic> json) => _$OrderEntryFromJson(json);

@override final  int orderId;
@override final  String? customOrderNumber;
@override final  DateTime? createdOn;
@override final  String? status;
@override final  String? statusName;
@override final  String? paymentMethodName;
@override final  String? orderStatus;
@override final  String? shippingStatus;
@override@JsonKey() final  int itemCount;
@override final  String? formattedOrderTotal;

/// Create a copy of OrderEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderEntryCopyWith<_OrderEntry> get copyWith => __$OrderEntryCopyWithImpl<_OrderEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderEntry&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.customOrderNumber, customOrderNumber) || other.customOrderNumber == customOrderNumber)&&(identical(other.createdOn, createdOn) || other.createdOn == createdOn)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&(identical(other.paymentMethodName, paymentMethodName) || other.paymentMethodName == paymentMethodName)&&(identical(other.orderStatus, orderStatus) || other.orderStatus == orderStatus)&&(identical(other.shippingStatus, shippingStatus) || other.shippingStatus == shippingStatus)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.formattedOrderTotal, formattedOrderTotal) || other.formattedOrderTotal == formattedOrderTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderId,customOrderNumber,createdOn,status,statusName,paymentMethodName,orderStatus,shippingStatus,itemCount,formattedOrderTotal);
}

@override
String toString() {
    return 'OrderEntry(orderId: $orderId, customOrderNumber: $customOrderNumber, createdOn: $createdOn, status: $status, statusName: $statusName, paymentMethodName: $paymentMethodName, orderStatus: $orderStatus, shippingStatus: $shippingStatus, itemCount: $itemCount, formattedOrderTotal: $formattedOrderTotal)';
}


}

/// @nodoc
abstract mixin class _$OrderEntryCopyWith<$Res> implements $OrderEntryCopyWith<$Res> {
  factory _$OrderEntryCopyWith(_OrderEntry value, $Res Function(_OrderEntry) _then) = __$OrderEntryCopyWithImpl;
@override @useResult
$Res call({
 int orderId, String? customOrderNumber, DateTime? createdOn, String? status, String? statusName, String? paymentMethodName, String? orderStatus, String? shippingStatus, int itemCount, String? formattedOrderTotal
});




}
/// @nodoc
class __$OrderEntryCopyWithImpl<$Res>
    implements _$OrderEntryCopyWith<$Res> {
  __$OrderEntryCopyWithImpl(this._self, this._then);

  final _OrderEntry _self;
  final $Res Function(_OrderEntry) _then;

/// Create a copy of OrderEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? customOrderNumber = freezed,Object? createdOn = freezed,Object? status = freezed,Object? statusName = freezed,Object? paymentMethodName = freezed,Object? orderStatus = freezed,Object? shippingStatus = freezed,Object? itemCount = null,Object? formattedOrderTotal = freezed,}) {
  return _then(_OrderEntry(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,customOrderNumber: freezed == customOrderNumber ? _self.customOrderNumber : customOrderNumber // ignore: cast_nullable_to_non_nullable
as String?,createdOn: freezed == createdOn ? _self.createdOn : createdOn // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusName: freezed == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String?,paymentMethodName: freezed == paymentMethodName ? _self.paymentMethodName : paymentMethodName // ignore: cast_nullable_to_non_nullable
as String?,orderStatus: freezed == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as String?,shippingStatus: freezed == shippingStatus ? _self.shippingStatus : shippingStatus // ignore: cast_nullable_to_non_nullable
as String?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,formattedOrderTotal: freezed == formattedOrderTotal ? _self.formattedOrderTotal : formattedOrderTotal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ReorderResult {

 int get addedProducts; List<String> get warnings;
/// Create a copy of ReorderResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReorderResultCopyWith<ReorderResult> get copyWith => _$ReorderResultCopyWithImpl<ReorderResult>(this as ReorderResult, _$identity);

  /// Serializes this ReorderResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReorderResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReorderResult&&(identical(other.addedProducts, _this.addedProducts) || other.addedProducts == _this.addedProducts)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReorderResult;
  return Object.hash(runtimeType,_this.addedProducts,const DeepCollectionEquality().hash(_this.warnings));
}

@override
String toString() {
  final _this = this as ReorderResult;
  return 'ReorderResult(addedProducts: ${_this.addedProducts}, warnings: ${_this.warnings})';
}


}

/// @nodoc
abstract mixin class $ReorderResultCopyWith<$Res>  {
  factory $ReorderResultCopyWith(ReorderResult value, $Res Function(ReorderResult) _then) = _$ReorderResultCopyWithImpl;
@useResult
$Res call({
 int addedProducts, List<String> warnings
});




}
/// @nodoc
class _$ReorderResultCopyWithImpl<$Res>
    implements $ReorderResultCopyWith<$Res> {
  _$ReorderResultCopyWithImpl(this._self, this._then);

  final ReorderResult _self;
  final $Res Function(ReorderResult) _then;

/// Create a copy of ReorderResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? addedProducts = null,Object? warnings = null,}) {
  return _then(ReorderResult(
addedProducts: null == addedProducts ? _self.addedProducts : addedProducts // ignore: cast_nullable_to_non_nullable
as int,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReorderResult].
extension ReorderResultPatterns on ReorderResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReorderResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReorderResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReorderResult value)  $default,){
final _that = this;
switch (_that) {
case _ReorderResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReorderResult value)?  $default,){
final _that = this;
switch (_that) {
case _ReorderResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int addedProducts,  List<String> warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReorderResult() when $default != null:
return $default(_that.addedProducts,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int addedProducts,  List<String> warnings)  $default,) {final _that = this;
switch (_that) {
case _ReorderResult():
return $default(_that.addedProducts,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int addedProducts,  List<String> warnings)?  $default,) {final _that = this;
switch (_that) {
case _ReorderResult() when $default != null:
return $default(_that.addedProducts,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReorderResult implements ReorderResult {
  const _ReorderResult({this.addedProducts = 0,  List<String> warnings = const <String>[]}): _warnings = warnings;
  factory _ReorderResult.fromJson(Map<String, dynamic> json) => _$ReorderResultFromJson(json);

@override@JsonKey() final  int addedProducts;
 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}


/// Create a copy of ReorderResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReorderResultCopyWith<_ReorderResult> get copyWith => __$ReorderResultCopyWithImpl<_ReorderResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReorderResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReorderResult&&(identical(other.addedProducts, addedProducts) || other.addedProducts == addedProducts)&&const DeepCollectionEquality().equals(other.warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,addedProducts,const DeepCollectionEquality().hash(_warnings));
}

@override
String toString() {
    return 'ReorderResult(addedProducts: $addedProducts, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$ReorderResultCopyWith<$Res> implements $ReorderResultCopyWith<$Res> {
  factory _$ReorderResultCopyWith(_ReorderResult value, $Res Function(_ReorderResult) _then) = __$ReorderResultCopyWithImpl;
@override @useResult
$Res call({
 int addedProducts, List<String> warnings
});




}
/// @nodoc
class __$ReorderResultCopyWithImpl<$Res>
    implements _$ReorderResultCopyWith<$Res> {
  __$ReorderResultCopyWithImpl(this._self, this._then);

  final _ReorderResult _self;
  final $Res Function(_ReorderResult) _then;

/// Create a copy of ReorderResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? addedProducts = null,Object? warnings = null,}) {
  return _then(_ReorderResult(
addedProducts: null == addedProducts ? _self.addedProducts : addedProducts // ignore: cast_nullable_to_non_nullable
as int,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
