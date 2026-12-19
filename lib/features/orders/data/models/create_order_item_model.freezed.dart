// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_order_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateOrderItemModel {

@JsonKey(name: 'book_id') int get bookId;@JsonKey(name: 'borrowing_days') int get borrowingDays;
/// Create a copy of CreateOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateOrderItemModelCopyWith<CreateOrderItemModel> get copyWith => _$CreateOrderItemModelCopyWithImpl<CreateOrderItemModel>(this as CreateOrderItemModel, _$identity);

  /// Serializes this CreateOrderItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateOrderItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateOrderItemModel&&(identical(other.bookId, _this.bookId) || other.bookId == _this.bookId)&&(identical(other.borrowingDays, _this.borrowingDays) || other.borrowingDays == _this.borrowingDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateOrderItemModel;
  return Object.hash(runtimeType,_this.bookId,_this.borrowingDays);
}

@override
String toString() {
  final _this = this as CreateOrderItemModel;
  return 'CreateOrderItemModel(bookId: ${_this.bookId}, borrowingDays: ${_this.borrowingDays})';
}


}

/// @nodoc
abstract mixin class $CreateOrderItemModelCopyWith<$Res>  {
  factory $CreateOrderItemModelCopyWith(CreateOrderItemModel value, $Res Function(CreateOrderItemModel) _then) = _$CreateOrderItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'book_id') int bookId,@JsonKey(name: 'borrowing_days') int borrowingDays
});




}
/// @nodoc
class _$CreateOrderItemModelCopyWithImpl<$Res>
    implements $CreateOrderItemModelCopyWith<$Res> {
  _$CreateOrderItemModelCopyWithImpl(this._self, this._then);

  final CreateOrderItemModel _self;
  final $Res Function(CreateOrderItemModel) _then;

/// Create a copy of CreateOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookId = null,Object? borrowingDays = null,}) {
  return _then(CreateOrderItemModel(
bookId: null == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as int,borrowingDays: null == borrowingDays ? _self.borrowingDays : borrowingDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateOrderItemModel].
extension CreateOrderItemModelPatterns on CreateOrderItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateOrderItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateOrderItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateOrderItemModel value)  $default,){
final _that = this;
switch (_that) {
case _CreateOrderItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateOrderItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _CreateOrderItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'book_id')  int bookId, @JsonKey(name: 'borrowing_days')  int borrowingDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateOrderItemModel() when $default != null:
return $default(_that.bookId,_that.borrowingDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'book_id')  int bookId, @JsonKey(name: 'borrowing_days')  int borrowingDays)  $default,) {final _that = this;
switch (_that) {
case _CreateOrderItemModel():
return $default(_that.bookId,_that.borrowingDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'book_id')  int bookId, @JsonKey(name: 'borrowing_days')  int borrowingDays)?  $default,) {final _that = this;
switch (_that) {
case _CreateOrderItemModel() when $default != null:
return $default(_that.bookId,_that.borrowingDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateOrderItemModel extends CreateOrderItemModel {
  const _CreateOrderItemModel({@JsonKey(name: 'book_id') required this.bookId, @JsonKey(name: 'borrowing_days') required this.borrowingDays}): super._();
  factory _CreateOrderItemModel.fromJson(Map<String, dynamic> json) => _$CreateOrderItemModelFromJson(json);

@override@JsonKey(name: 'book_id') final  int bookId;
@override@JsonKey(name: 'borrowing_days') final  int borrowingDays;

/// Create a copy of CreateOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateOrderItemModelCopyWith<_CreateOrderItemModel> get copyWith => __$CreateOrderItemModelCopyWithImpl<_CreateOrderItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateOrderItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateOrderItemModel&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.borrowingDays, borrowingDays) || other.borrowingDays == borrowingDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bookId,borrowingDays);
}

@override
String toString() {
    return 'CreateOrderItemModel(bookId: $bookId, borrowingDays: $borrowingDays)';
}


}

/// @nodoc
abstract mixin class _$CreateOrderItemModelCopyWith<$Res> implements $CreateOrderItemModelCopyWith<$Res> {
  factory _$CreateOrderItemModelCopyWith(_CreateOrderItemModel value, $Res Function(_CreateOrderItemModel) _then) = __$CreateOrderItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'book_id') int bookId,@JsonKey(name: 'borrowing_days') int borrowingDays
});




}
/// @nodoc
class __$CreateOrderItemModelCopyWithImpl<$Res>
    implements _$CreateOrderItemModelCopyWith<$Res> {
  __$CreateOrderItemModelCopyWithImpl(this._self, this._then);

  final _CreateOrderItemModel _self;
  final $Res Function(_CreateOrderItemModel) _then;

/// Create a copy of CreateOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookId = null,Object? borrowingDays = null,}) {
  return _then(_CreateOrderItemModel(
bookId: null == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as int,borrowingDays: null == borrowingDays ? _self.borrowingDays : borrowingDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
