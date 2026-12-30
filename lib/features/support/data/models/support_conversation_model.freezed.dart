// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_conversation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupportConversationModel {

 int get id;@JsonKey(name: 'user_id') int get userId;@JsonKey(name: 'user', readValue: _readUsername) String? get username; String get status;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;@JsonKey(name: 'unread_count') int get unreadCount;
/// Create a copy of SupportConversationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportConversationModelCopyWith<SupportConversationModel> get copyWith => _$SupportConversationModelCopyWithImpl<SupportConversationModel>(this as SupportConversationModel, _$identity);

  /// Serializes this SupportConversationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupportConversationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportConversationModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportConversationModel;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.username,_this.status,_this.createdAt,_this.updatedAt,_this.unreadCount);
}

@override
String toString() {
  final _this = this as SupportConversationModel;
  return 'SupportConversationModel(id: ${_this.id}, userId: ${_this.userId}, username: ${_this.username}, status: ${_this.status}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, unreadCount: ${_this.unreadCount})';
}


}

/// @nodoc
abstract mixin class $SupportConversationModelCopyWith<$Res>  {
  factory $SupportConversationModelCopyWith(SupportConversationModel value, $Res Function(SupportConversationModel) _then) = _$SupportConversationModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'user_id') int userId,@JsonKey(name: 'user', readValue: _readUsername) String? username, String status,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'unread_count') int unreadCount
});




}
/// @nodoc
class _$SupportConversationModelCopyWithImpl<$Res>
    implements $SupportConversationModelCopyWith<$Res> {
  _$SupportConversationModelCopyWithImpl(this._self, this._then);

  final SupportConversationModel _self;
  final $Res Function(SupportConversationModel) _then;

/// Create a copy of SupportConversationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? username = freezed,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? unreadCount = null,}) {
  return _then(SupportConversationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportConversationModel].
extension SupportConversationModelPatterns on SupportConversationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportConversationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportConversationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportConversationModel value)  $default,){
final _that = this;
switch (_that) {
case _SupportConversationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportConversationModel value)?  $default,){
final _that = this;
switch (_that) {
case _SupportConversationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'user', readValue: _readUsername)  String? username,  String status, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'unread_count')  int unreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportConversationModel() when $default != null:
return $default(_that.id,_that.userId,_that.username,_that.status,_that.createdAt,_that.updatedAt,_that.unreadCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'user', readValue: _readUsername)  String? username,  String status, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'unread_count')  int unreadCount)  $default,) {final _that = this;
switch (_that) {
case _SupportConversationModel():
return $default(_that.id,_that.userId,_that.username,_that.status,_that.createdAt,_that.updatedAt,_that.unreadCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'user', readValue: _readUsername)  String? username,  String status, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'unread_count')  int unreadCount)?  $default,) {final _that = this;
switch (_that) {
case _SupportConversationModel() when $default != null:
return $default(_that.id,_that.userId,_that.username,_that.status,_that.createdAt,_that.updatedAt,_that.unreadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupportConversationModel extends SupportConversationModel {
  const _SupportConversationModel({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'user', readValue: _readUsername) this.username, required this.status, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, @JsonKey(name: 'unread_count') this.unreadCount = 0}): super._();
  factory _SupportConversationModel.fromJson(Map<String, dynamic> json) => _$SupportConversationModelFromJson(json);

@override final  int id;
@override@JsonKey(name: 'user_id') final  int userId;
@override@JsonKey(name: 'user', readValue: _readUsername) final  String? username;
@override final  String status;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
@override@JsonKey(name: 'unread_count') final  int unreadCount;

/// Create a copy of SupportConversationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportConversationModelCopyWith<_SupportConversationModel> get copyWith => __$SupportConversationModelCopyWithImpl<_SupportConversationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportConversationModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportConversationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,username,status,createdAt,updatedAt,unreadCount);
}

@override
String toString() {
    return 'SupportConversationModel(id: $id, userId: $userId, username: $username, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class _$SupportConversationModelCopyWith<$Res> implements $SupportConversationModelCopyWith<$Res> {
  factory _$SupportConversationModelCopyWith(_SupportConversationModel value, $Res Function(_SupportConversationModel) _then) = __$SupportConversationModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'user_id') int userId,@JsonKey(name: 'user', readValue: _readUsername) String? username, String status,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'unread_count') int unreadCount
});




}
/// @nodoc
class __$SupportConversationModelCopyWithImpl<$Res>
    implements _$SupportConversationModelCopyWith<$Res> {
  __$SupportConversationModelCopyWithImpl(this._self, this._then);

  final _SupportConversationModel _self;
  final $Res Function(_SupportConversationModel) _then;

/// Create a copy of SupportConversationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? username = freezed,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? unreadCount = null,}) {
  return _then(_SupportConversationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
