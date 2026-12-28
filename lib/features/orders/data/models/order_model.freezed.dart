// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderModel {

 int get id; String get address;@JsonKey(name: "user_id") int get userId; String get status; double get totalAmount;@JsonKey(name: "borrowed_at") String get borrowedAt;@JsonKey(name: "is_paid") bool get isPaid; double get dailyRate;@JsonKey(name: 'order_items') List<OrderItemModel> get orderItems;@JsonKey(name: 'payment_method') String get paymentMethod;@JsonKey(name: 'delivery_status') String get deliveryStatus;
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderModelCopyWith<OrderModel> get copyWith => _$OrderModelCopyWithImpl<OrderModel>(this as OrderModel, _$identity);

  /// Serializes this OrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount)&&(identical(other.borrowedAt, _this.borrowedAt) || other.borrowedAt == _this.borrowedAt)&&(identical(other.isPaid, _this.isPaid) || other.isPaid == _this.isPaid)&&(identical(other.dailyRate, _this.dailyRate) || other.dailyRate == _this.dailyRate)&&const DeepCollectionEquality().equals(other.orderItems, _this.orderItems)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderModel;
  return Object.hash(runtimeType,_this.id,_this.address,_this.userId,_this.status,_this.totalAmount,_this.borrowedAt,_this.isPaid,_this.dailyRate,const DeepCollectionEquality().hash(_this.orderItems),_this.paymentMethod,_this.deliveryStatus);
}

@override
String toString() {
  final _this = this as OrderModel;
  return 'OrderModel(id: ${_this.id}, address: ${_this.address}, userId: ${_this.userId}, status: ${_this.status}, totalAmount: ${_this.totalAmount}, borrowedAt: ${_this.borrowedAt}, isPaid: ${_this.isPaid}, dailyRate: ${_this.dailyRate}, orderItems: ${_this.orderItems}, paymentMethod: ${_this.paymentMethod}, deliveryStatus: ${_this.deliveryStatus})';
}


}

/// @nodoc
abstract mixin class $OrderModelCopyWith<$Res>  {
  factory $OrderModelCopyWith(OrderModel value, $Res Function(OrderModel) _then) = _$OrderModelCopyWithImpl;
@useResult
$Res call({
 int id, String address,@JsonKey(name: "user_id") int userId, String status, double totalAmount,@JsonKey(name: "borrowed_at") String borrowedAt,@JsonKey(name: "is_paid") bool isPaid, double dailyRate,@JsonKey(name: 'order_items') List<OrderItemModel> orderItems,@JsonKey(name: 'payment_method') String paymentMethod,@JsonKey(name: 'delivery_status') String deliveryStatus
});




}
/// @nodoc
class _$OrderModelCopyWithImpl<$Res>
    implements $OrderModelCopyWith<$Res> {
  _$OrderModelCopyWithImpl(this._self, this._then);

  final OrderModel _self;
  final $Res Function(OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? address = null,Object? userId = null,Object? status = null,Object? totalAmount = null,Object? borrowedAt = null,Object? isPaid = null,Object? dailyRate = null,Object? orderItems = null,Object? paymentMethod = null,Object? deliveryStatus = null,}) {
  return _then(OrderModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,borrowedAt: null == borrowedAt ? _self.borrowedAt : borrowedAt // ignore: cast_nullable_to_non_nullable
as String,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,dailyRate: null == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double,orderItems: null == orderItems ? _self.orderItems : orderItems // ignore: cast_nullable_to_non_nullable
as List<OrderItemModel>,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderModel].
extension OrderModelPatterns on OrderModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String address, @JsonKey(name: "user_id")  int userId,  String status,  double totalAmount, @JsonKey(name: "borrowed_at")  String borrowedAt, @JsonKey(name: "is_paid")  bool isPaid,  double dailyRate, @JsonKey(name: 'order_items')  List<OrderItemModel> orderItems, @JsonKey(name: 'payment_method')  String paymentMethod, @JsonKey(name: 'delivery_status')  String deliveryStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.id,_that.address,_that.userId,_that.status,_that.totalAmount,_that.borrowedAt,_that.isPaid,_that.dailyRate,_that.orderItems,_that.paymentMethod,_that.deliveryStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String address, @JsonKey(name: "user_id")  int userId,  String status,  double totalAmount, @JsonKey(name: "borrowed_at")  String borrowedAt, @JsonKey(name: "is_paid")  bool isPaid,  double dailyRate, @JsonKey(name: 'order_items')  List<OrderItemModel> orderItems, @JsonKey(name: 'payment_method')  String paymentMethod, @JsonKey(name: 'delivery_status')  String deliveryStatus)  $default,) {final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that.id,_that.address,_that.userId,_that.status,_that.totalAmount,_that.borrowedAt,_that.isPaid,_that.dailyRate,_that.orderItems,_that.paymentMethod,_that.deliveryStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String address, @JsonKey(name: "user_id")  int userId,  String status,  double totalAmount, @JsonKey(name: "borrowed_at")  String borrowedAt, @JsonKey(name: "is_paid")  bool isPaid,  double dailyRate, @JsonKey(name: 'order_items')  List<OrderItemModel> orderItems, @JsonKey(name: 'payment_method')  String paymentMethod, @JsonKey(name: 'delivery_status')  String deliveryStatus)?  $default,) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.id,_that.address,_that.userId,_that.status,_that.totalAmount,_that.borrowedAt,_that.isPaid,_that.dailyRate,_that.orderItems,_that.paymentMethod,_that.deliveryStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderModel extends OrderModel {
  const _OrderModel({required this.id, required this.address, @JsonKey(name: "user_id") required this.userId, required this.status, required this.totalAmount, @JsonKey(name: "borrowed_at") required this.borrowedAt, @JsonKey(name: "is_paid") required this.isPaid, required this.dailyRate, @JsonKey(name: 'order_items') required  List<OrderItemModel> orderItems, @JsonKey(name: 'payment_method') required this.paymentMethod, @JsonKey(name: 'delivery_status') required this.deliveryStatus}): _orderItems = orderItems,super._();
  factory _OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);

@override final  int id;
@override final  String address;
@override@JsonKey(name: "user_id") final  int userId;
@override final  String status;
@override final  double totalAmount;
@override@JsonKey(name: "borrowed_at") final  String borrowedAt;
@override@JsonKey(name: "is_paid") final  bool isPaid;
@override final  double dailyRate;
 final  List<OrderItemModel> _orderItems;
@override@JsonKey(name: 'order_items') List<OrderItemModel> get orderItems {
  if (_orderItems is EqualUnmodifiableListView) return _orderItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderItems);
}

@override@JsonKey(name: 'payment_method') final  String paymentMethod;
@override@JsonKey(name: 'delivery_status') final  String deliveryStatus;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderModelCopyWith<_OrderModel> get copyWith => __$OrderModelCopyWithImpl<_OrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.address, address) || other.address == address)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.borrowedAt, borrowedAt) || other.borrowedAt == borrowedAt)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&const DeepCollectionEquality().equals(other.orderItems, _orderItems)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,address,userId,status,totalAmount,borrowedAt,isPaid,dailyRate,const DeepCollectionEquality().hash(_orderItems),paymentMethod,deliveryStatus);
}

@override
String toString() {
    return 'OrderModel(id: $id, address: $address, userId: $userId, status: $status, totalAmount: $totalAmount, borrowedAt: $borrowedAt, isPaid: $isPaid, dailyRate: $dailyRate, orderItems: $orderItems, paymentMethod: $paymentMethod, deliveryStatus: $deliveryStatus)';
}


}

/// @nodoc
abstract mixin class _$OrderModelCopyWith<$Res> implements $OrderModelCopyWith<$Res> {
  factory _$OrderModelCopyWith(_OrderModel value, $Res Function(_OrderModel) _then) = __$OrderModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String address,@JsonKey(name: "user_id") int userId, String status, double totalAmount,@JsonKey(name: "borrowed_at") String borrowedAt,@JsonKey(name: "is_paid") bool isPaid, double dailyRate,@JsonKey(name: 'order_items') List<OrderItemModel> orderItems,@JsonKey(name: 'payment_method') String paymentMethod,@JsonKey(name: 'delivery_status') String deliveryStatus
});




}
/// @nodoc
class __$OrderModelCopyWithImpl<$Res>
    implements _$OrderModelCopyWith<$Res> {
  __$OrderModelCopyWithImpl(this._self, this._then);

  final _OrderModel _self;
  final $Res Function(_OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? address = null,Object? userId = null,Object? status = null,Object? totalAmount = null,Object? borrowedAt = null,Object? isPaid = null,Object? dailyRate = null,Object? orderItems = null,Object? paymentMethod = null,Object? deliveryStatus = null,}) {
  return _then(_OrderModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,borrowedAt: null == borrowedAt ? _self.borrowedAt : borrowedAt // ignore: cast_nullable_to_non_nullable
as String,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,dailyRate: null == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double,orderItems: null == orderItems ? _self._orderItems : orderItems // ignore: cast_nullable_to_non_nullable
as List<OrderItemModel>,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
