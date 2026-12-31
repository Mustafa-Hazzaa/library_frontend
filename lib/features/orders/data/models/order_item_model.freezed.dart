// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderItemModel {

 int get id;@JsonKey(name: "borrowing_days") int get borrowingDays;@JsonKey(fromJson: toDouble) double get subtotal;@JsonKey(name: 'daily_rate', fromJson: toDouble) double get dailyRate; String get status;@JsonKey(name: "borrowed_at") String? get borrowedAt;@JsonKey(name: "due_at") String? get dueAt;@JsonKey(name: "book") BookModel get bookModel;
/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemModelCopyWith<OrderItemModel> get copyWith => _$OrderItemModelCopyWithImpl<OrderItemModel>(this as OrderItemModel, _$identity);

  /// Serializes this OrderItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.borrowingDays, _this.borrowingDays) || other.borrowingDays == _this.borrowingDays)&&(identical(other.subtotal, _this.subtotal) || other.subtotal == _this.subtotal)&&(identical(other.dailyRate, _this.dailyRate) || other.dailyRate == _this.dailyRate)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.borrowedAt, _this.borrowedAt) || other.borrowedAt == _this.borrowedAt)&&(identical(other.dueAt, _this.dueAt) || other.dueAt == _this.dueAt)&&(identical(other.bookModel, _this.bookModel) || other.bookModel == _this.bookModel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderItemModel;
  return Object.hash(runtimeType,_this.id,_this.borrowingDays,_this.subtotal,_this.dailyRate,_this.status,_this.borrowedAt,_this.dueAt,_this.bookModel);
}

@override
String toString() {
  final _this = this as OrderItemModel;
  return 'OrderItemModel(id: ${_this.id}, borrowingDays: ${_this.borrowingDays}, subtotal: ${_this.subtotal}, dailyRate: ${_this.dailyRate}, status: ${_this.status}, borrowedAt: ${_this.borrowedAt}, dueAt: ${_this.dueAt}, bookModel: ${_this.bookModel})';
}


}

/// @nodoc
abstract mixin class $OrderItemModelCopyWith<$Res>  {
  factory $OrderItemModelCopyWith(OrderItemModel value, $Res Function(OrderItemModel) _then) = _$OrderItemModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: "borrowing_days") int borrowingDays,@JsonKey(fromJson: toDouble) double subtotal,@JsonKey(name: 'daily_rate', fromJson: toDouble) double dailyRate, String status,@JsonKey(name: "borrowed_at") String? borrowedAt,@JsonKey(name: "due_at") String? dueAt,@JsonKey(name: "book") BookModel bookModel
});


$BookModelCopyWith<$Res> get bookModel;

}
/// @nodoc
class _$OrderItemModelCopyWithImpl<$Res>
    implements $OrderItemModelCopyWith<$Res> {
  _$OrderItemModelCopyWithImpl(this._self, this._then);

  final OrderItemModel _self;
  final $Res Function(OrderItemModel) _then;

/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? borrowingDays = null,Object? subtotal = null,Object? dailyRate = null,Object? status = null,Object? borrowedAt = freezed,Object? dueAt = freezed,Object? bookModel = null,}) {
  return _then(OrderItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,borrowingDays: null == borrowingDays ? _self.borrowingDays : borrowingDays // ignore: cast_nullable_to_non_nullable
as int,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,dailyRate: null == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,borrowedAt: freezed == borrowedAt ? _self.borrowedAt : borrowedAt // ignore: cast_nullable_to_non_nullable
as String?,dueAt: freezed == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as String?,bookModel: null == bookModel ? _self.bookModel : bookModel // ignore: cast_nullable_to_non_nullable
as BookModel,
  ));
}
/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookModelCopyWith<$Res> get bookModel {
  
  return $BookModelCopyWith<$Res>(_self.bookModel, (value) {
    return _then(_self.copyWith(bookModel: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderItemModel].
extension OrderItemModelPatterns on OrderItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: "borrowing_days")  int borrowingDays, @JsonKey(fromJson: toDouble)  double subtotal, @JsonKey(name: 'daily_rate', fromJson: toDouble)  double dailyRate,  String status, @JsonKey(name: "borrowed_at")  String? borrowedAt, @JsonKey(name: "due_at")  String? dueAt, @JsonKey(name: "book")  BookModel bookModel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItemModel() when $default != null:
return $default(_that.id,_that.borrowingDays,_that.subtotal,_that.dailyRate,_that.status,_that.borrowedAt,_that.dueAt,_that.bookModel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: "borrowing_days")  int borrowingDays, @JsonKey(fromJson: toDouble)  double subtotal, @JsonKey(name: 'daily_rate', fromJson: toDouble)  double dailyRate,  String status, @JsonKey(name: "borrowed_at")  String? borrowedAt, @JsonKey(name: "due_at")  String? dueAt, @JsonKey(name: "book")  BookModel bookModel)  $default,) {final _that = this;
switch (_that) {
case _OrderItemModel():
return $default(_that.id,_that.borrowingDays,_that.subtotal,_that.dailyRate,_that.status,_that.borrowedAt,_that.dueAt,_that.bookModel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: "borrowing_days")  int borrowingDays, @JsonKey(fromJson: toDouble)  double subtotal, @JsonKey(name: 'daily_rate', fromJson: toDouble)  double dailyRate,  String status, @JsonKey(name: "borrowed_at")  String? borrowedAt, @JsonKey(name: "due_at")  String? dueAt, @JsonKey(name: "book")  BookModel bookModel)?  $default,) {final _that = this;
switch (_that) {
case _OrderItemModel() when $default != null:
return $default(_that.id,_that.borrowingDays,_that.subtotal,_that.dailyRate,_that.status,_that.borrowedAt,_that.dueAt,_that.bookModel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItemModel extends OrderItemModel {
  const _OrderItemModel({required this.id, @JsonKey(name: "borrowing_days") required this.borrowingDays, @JsonKey(fromJson: toDouble) required this.subtotal, @JsonKey(name: 'daily_rate', fromJson: toDouble) required this.dailyRate, required this.status, @JsonKey(name: "borrowed_at") this.borrowedAt, @JsonKey(name: "due_at") this.dueAt, @JsonKey(name: "book") required this.bookModel}): super._();
  factory _OrderItemModel.fromJson(Map<String, dynamic> json) => _$OrderItemModelFromJson(json);

@override final  int id;
@override@JsonKey(name: "borrowing_days") final  int borrowingDays;
@override@JsonKey(fromJson: toDouble) final  double subtotal;
@override@JsonKey(name: 'daily_rate', fromJson: toDouble) final  double dailyRate;
@override final  String status;
@override@JsonKey(name: "borrowed_at") final  String? borrowedAt;
@override@JsonKey(name: "due_at") final  String? dueAt;
@override@JsonKey(name: "book") final  BookModel bookModel;

/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemModelCopyWith<_OrderItemModel> get copyWith => __$OrderItemModelCopyWithImpl<_OrderItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.borrowingDays, borrowingDays) || other.borrowingDays == borrowingDays)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.status, status) || other.status == status)&&(identical(other.borrowedAt, borrowedAt) || other.borrowedAt == borrowedAt)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.bookModel, bookModel) || other.bookModel == bookModel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,borrowingDays,subtotal,dailyRate,status,borrowedAt,dueAt,bookModel);
}

@override
String toString() {
    return 'OrderItemModel(id: $id, borrowingDays: $borrowingDays, subtotal: $subtotal, dailyRate: $dailyRate, status: $status, borrowedAt: $borrowedAt, dueAt: $dueAt, bookModel: $bookModel)';
}


}

/// @nodoc
abstract mixin class _$OrderItemModelCopyWith<$Res> implements $OrderItemModelCopyWith<$Res> {
  factory _$OrderItemModelCopyWith(_OrderItemModel value, $Res Function(_OrderItemModel) _then) = __$OrderItemModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: "borrowing_days") int borrowingDays,@JsonKey(fromJson: toDouble) double subtotal,@JsonKey(name: 'daily_rate', fromJson: toDouble) double dailyRate, String status,@JsonKey(name: "borrowed_at") String? borrowedAt,@JsonKey(name: "due_at") String? dueAt,@JsonKey(name: "book") BookModel bookModel
});


@override $BookModelCopyWith<$Res> get bookModel;

}
/// @nodoc
class __$OrderItemModelCopyWithImpl<$Res>
    implements _$OrderItemModelCopyWith<$Res> {
  __$OrderItemModelCopyWithImpl(this._self, this._then);

  final _OrderItemModel _self;
  final $Res Function(_OrderItemModel) _then;

/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? borrowingDays = null,Object? subtotal = null,Object? dailyRate = null,Object? status = null,Object? borrowedAt = freezed,Object? dueAt = freezed,Object? bookModel = null,}) {
  return _then(_OrderItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,borrowingDays: null == borrowingDays ? _self.borrowingDays : borrowingDays // ignore: cast_nullable_to_non_nullable
as int,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,dailyRate: null == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,borrowedAt: freezed == borrowedAt ? _self.borrowedAt : borrowedAt // ignore: cast_nullable_to_non_nullable
as String?,dueAt: freezed == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as String?,bookModel: null == bookModel ? _self.bookModel : bookModel // ignore: cast_nullable_to_non_nullable
as BookModel,
  ));
}

/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookModelCopyWith<$Res> get bookModel {
  
  return $BookModelCopyWith<$Res>(_self.bookModel, (value) {
    return _then(_self.copyWith(bookModel: value));
  });
}
}

// dart format on
