// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_support_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminSupportState {

 List<SupportMessage> get messages; List<PendingMessage> get pending;
/// Create a copy of AdminSupportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminSupportStateCopyWith<AdminSupportState> get copyWith => _$AdminSupportStateCopyWithImpl<AdminSupportState>(this as AdminSupportState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminSupportState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminSupportState&&const DeepCollectionEquality().equals(other.messages, _this.messages)&&const DeepCollectionEquality().equals(other.pending, _this.pending));
}


@override
int get hashCode {
  final _this = this as AdminSupportState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.messages),const DeepCollectionEquality().hash(_this.pending));
}

@override
String toString() {
  final _this = this as AdminSupportState;
  return 'AdminSupportState(messages: ${_this.messages}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $AdminSupportStateCopyWith<$Res>  {
  factory $AdminSupportStateCopyWith(AdminSupportState value, $Res Function(AdminSupportState) _then) = _$AdminSupportStateCopyWithImpl;
@useResult
$Res call({
 List<SupportMessage> messages, List<PendingMessage> pending
});




}
/// @nodoc
class _$AdminSupportStateCopyWithImpl<$Res>
    implements $AdminSupportStateCopyWith<$Res> {
  _$AdminSupportStateCopyWithImpl(this._self, this._then);

  final AdminSupportState _self;
  final $Res Function(AdminSupportState) _then;

/// Create a copy of AdminSupportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,Object? pending = null,}) {
  return _then(AdminSupportState(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<SupportMessage>,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingMessage>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminSupportState].
extension AdminSupportStatePatterns on AdminSupportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminSupportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminSupportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminSupportState value)  $default,){
final _that = this;
switch (_that) {
case _AdminSupportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminSupportState value)?  $default,){
final _that = this;
switch (_that) {
case _AdminSupportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SupportMessage> messages,  List<PendingMessage> pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminSupportState() when $default != null:
return $default(_that.messages,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SupportMessage> messages,  List<PendingMessage> pending)  $default,) {final _that = this;
switch (_that) {
case _AdminSupportState():
return $default(_that.messages,_that.pending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SupportMessage> messages,  List<PendingMessage> pending)?  $default,) {final _that = this;
switch (_that) {
case _AdminSupportState() when $default != null:
return $default(_that.messages,_that.pending);case _:
  return null;

}
}

}

/// @nodoc


class _AdminSupportState implements AdminSupportState {
  const _AdminSupportState({required  List<SupportMessage> messages,  List<PendingMessage> pending = const <PendingMessage>[]}): _messages = messages,_pending = pending;
  

 final  List<SupportMessage> _messages;
@override List<SupportMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

 final  List<PendingMessage> _pending;
@override@JsonKey() List<PendingMessage> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}


/// Create a copy of AdminSupportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminSupportStateCopyWith<_AdminSupportState> get copyWith => __$AdminSupportStateCopyWithImpl<_AdminSupportState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminSupportState&&const DeepCollectionEquality().equals(other.messages, _messages)&&const DeepCollectionEquality().equals(other.pending, _pending));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),const DeepCollectionEquality().hash(_pending));
}

@override
String toString() {
    return 'AdminSupportState(messages: $messages, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$AdminSupportStateCopyWith<$Res> implements $AdminSupportStateCopyWith<$Res> {
  factory _$AdminSupportStateCopyWith(_AdminSupportState value, $Res Function(_AdminSupportState) _then) = __$AdminSupportStateCopyWithImpl;
@override @useResult
$Res call({
 List<SupportMessage> messages, List<PendingMessage> pending
});




}
/// @nodoc
class __$AdminSupportStateCopyWithImpl<$Res>
    implements _$AdminSupportStateCopyWith<$Res> {
  __$AdminSupportStateCopyWithImpl(this._self, this._then);

  final _AdminSupportState _self;
  final $Res Function(_AdminSupportState) _then;

/// Create a copy of AdminSupportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? pending = null,}) {
  return _then(_AdminSupportState(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<SupportMessage>,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingMessage>,
  ));
}


}

// dart format on
