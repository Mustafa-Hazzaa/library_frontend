// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SupportState {

 SupportConversation get conversation; List<SupportMessage> get messages; List<PendingMessage> get pending;
/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportStateCopyWith<SupportState> get copyWith => _$SupportStateCopyWithImpl<SupportState>(this as SupportState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SupportState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportState&&(identical(other.conversation, _this.conversation) || other.conversation == _this.conversation)&&const DeepCollectionEquality().equals(other.messages, _this.messages)&&const DeepCollectionEquality().equals(other.pending, _this.pending));
}


@override
int get hashCode {
  final _this = this as SupportState;
  return Object.hash(runtimeType,_this.conversation,const DeepCollectionEquality().hash(_this.messages),const DeepCollectionEquality().hash(_this.pending));
}

@override
String toString() {
  final _this = this as SupportState;
  return 'SupportState(conversation: ${_this.conversation}, messages: ${_this.messages}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $SupportStateCopyWith<$Res>  {
  factory $SupportStateCopyWith(SupportState value, $Res Function(SupportState) _then) = _$SupportStateCopyWithImpl;
@useResult
$Res call({
 SupportConversation conversation, List<SupportMessage> messages, List<PendingMessage> pending
});


$SupportConversationCopyWith<$Res> get conversation;

}
/// @nodoc
class _$SupportStateCopyWithImpl<$Res>
    implements $SupportStateCopyWith<$Res> {
  _$SupportStateCopyWithImpl(this._self, this._then);

  final SupportState _self;
  final $Res Function(SupportState) _then;

/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conversation = null,Object? messages = null,Object? pending = null,}) {
  return _then(SupportState(
conversation: null == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as SupportConversation,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<SupportMessage>,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingMessage>,
  ));
}
/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupportConversationCopyWith<$Res> get conversation {
  
  return $SupportConversationCopyWith<$Res>(_self.conversation, (value) {
    return _then(_self.copyWith(conversation: value));
  });
}
}


/// Adds pattern-matching-related methods to [SupportState].
extension SupportStatePatterns on SupportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportState value)  $default,){
final _that = this;
switch (_that) {
case _SupportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportState value)?  $default,){
final _that = this;
switch (_that) {
case _SupportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SupportConversation conversation,  List<SupportMessage> messages,  List<PendingMessage> pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportState() when $default != null:
return $default(_that.conversation,_that.messages,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SupportConversation conversation,  List<SupportMessage> messages,  List<PendingMessage> pending)  $default,) {final _that = this;
switch (_that) {
case _SupportState():
return $default(_that.conversation,_that.messages,_that.pending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SupportConversation conversation,  List<SupportMessage> messages,  List<PendingMessage> pending)?  $default,) {final _that = this;
switch (_that) {
case _SupportState() when $default != null:
return $default(_that.conversation,_that.messages,_that.pending);case _:
  return null;

}
}

}

/// @nodoc


class _SupportState implements SupportState {
  const _SupportState({required this.conversation, required  List<SupportMessage> messages,  List<PendingMessage> pending = const <PendingMessage>[]}): _messages = messages,_pending = pending;
  

@override final  SupportConversation conversation;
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


/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportStateCopyWith<_SupportState> get copyWith => __$SupportStateCopyWithImpl<_SupportState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportState&&(identical(other.conversation, conversation) || other.conversation == conversation)&&const DeepCollectionEquality().equals(other.messages, _messages)&&const DeepCollectionEquality().equals(other.pending, _pending));
}


@override
int get hashCode {
    return Object.hash(runtimeType,conversation,const DeepCollectionEquality().hash(_messages),const DeepCollectionEquality().hash(_pending));
}

@override
String toString() {
    return 'SupportState(conversation: $conversation, messages: $messages, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$SupportStateCopyWith<$Res> implements $SupportStateCopyWith<$Res> {
  factory _$SupportStateCopyWith(_SupportState value, $Res Function(_SupportState) _then) = __$SupportStateCopyWithImpl;
@override @useResult
$Res call({
 SupportConversation conversation, List<SupportMessage> messages, List<PendingMessage> pending
});


@override $SupportConversationCopyWith<$Res> get conversation;

}
/// @nodoc
class __$SupportStateCopyWithImpl<$Res>
    implements _$SupportStateCopyWith<$Res> {
  __$SupportStateCopyWithImpl(this._self, this._then);

  final _SupportState _self;
  final $Res Function(_SupportState) _then;

/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conversation = null,Object? messages = null,Object? pending = null,}) {
  return _then(_SupportState(
conversation: null == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as SupportConversation,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<SupportMessage>,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingMessage>,
  ));
}

/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupportConversationCopyWith<$Res> get conversation {
  
  return $SupportConversationCopyWith<$Res>(_self.conversation, (value) {
    return _then(_self.copyWith(conversation: value));
  });
}
}

/// @nodoc
mixin _$PendingMessage {

 int get localId; String get text; bool get failed;
/// Create a copy of PendingMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingMessageCopyWith<PendingMessage> get copyWith => _$PendingMessageCopyWithImpl<PendingMessage>(this as PendingMessage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PendingMessage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingMessage&&(identical(other.localId, _this.localId) || other.localId == _this.localId)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}


@override
int get hashCode {
  final _this = this as PendingMessage;
  return Object.hash(runtimeType,_this.localId,_this.text,_this.failed);
}

@override
String toString() {
  final _this = this as PendingMessage;
  return 'PendingMessage(localId: ${_this.localId}, text: ${_this.text}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $PendingMessageCopyWith<$Res>  {
  factory $PendingMessageCopyWith(PendingMessage value, $Res Function(PendingMessage) _then) = _$PendingMessageCopyWithImpl;
@useResult
$Res call({
 int localId, String text, bool failed
});




}
/// @nodoc
class _$PendingMessageCopyWithImpl<$Res>
    implements $PendingMessageCopyWith<$Res> {
  _$PendingMessageCopyWithImpl(this._self, this._then);

  final PendingMessage _self;
  final $Res Function(PendingMessage) _then;

/// Create a copy of PendingMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localId = null,Object? text = null,Object? failed = null,}) {
  return _then(PendingMessage(
localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingMessage].
extension PendingMessagePatterns on PendingMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingMessage value)  $default,){
final _that = this;
switch (_that) {
case _PendingMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingMessage value)?  $default,){
final _that = this;
switch (_that) {
case _PendingMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int localId,  String text,  bool failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingMessage() when $default != null:
return $default(_that.localId,_that.text,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int localId,  String text,  bool failed)  $default,) {final _that = this;
switch (_that) {
case _PendingMessage():
return $default(_that.localId,_that.text,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int localId,  String text,  bool failed)?  $default,) {final _that = this;
switch (_that) {
case _PendingMessage() when $default != null:
return $default(_that.localId,_that.text,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _PendingMessage implements PendingMessage {
  const _PendingMessage({required this.localId, required this.text, this.failed = false});
  

@override final  int localId;
@override final  String text;
@override@JsonKey() final  bool failed;

/// Create a copy of PendingMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingMessageCopyWith<_PendingMessage> get copyWith => __$PendingMessageCopyWithImpl<_PendingMessage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingMessage&&(identical(other.localId, localId) || other.localId == localId)&&(identical(other.text, text) || other.text == text)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,localId,text,failed);
}

@override
String toString() {
    return 'PendingMessage(localId: $localId, text: $text, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$PendingMessageCopyWith<$Res> implements $PendingMessageCopyWith<$Res> {
  factory _$PendingMessageCopyWith(_PendingMessage value, $Res Function(_PendingMessage) _then) = __$PendingMessageCopyWithImpl;
@override @useResult
$Res call({
 int localId, String text, bool failed
});




}
/// @nodoc
class __$PendingMessageCopyWithImpl<$Res>
    implements _$PendingMessageCopyWith<$Res> {
  __$PendingMessageCopyWithImpl(this._self, this._then);

  final _PendingMessage _self;
  final $Res Function(_PendingMessage) _then;

/// Create a copy of PendingMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localId = null,Object? text = null,Object? failed = null,}) {
  return _then(_PendingMessage(
localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
