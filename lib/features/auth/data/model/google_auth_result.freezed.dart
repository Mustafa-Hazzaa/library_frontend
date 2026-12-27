// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'google_auth_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GoogleAuthResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleAuthResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GoogleAuthResult()';
}


}

/// @nodoc
class $GoogleAuthResultCopyWith<$Res>  {
$GoogleAuthResultCopyWith(GoogleAuthResult _, $Res Function(GoogleAuthResult) __);
}


/// Adds pattern-matching-related methods to [GoogleAuthResult].
extension GoogleAuthResultPatterns on GoogleAuthResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GoogleAuthenticated value)?  authenticated,TResult Function( GoogleRegistrationRequired value)?  registrationRequired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GoogleAuthenticated() when authenticated != null:
return authenticated(_that);case GoogleRegistrationRequired() when registrationRequired != null:
return registrationRequired(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GoogleAuthenticated value)  authenticated,required TResult Function( GoogleRegistrationRequired value)  registrationRequired,}){
final _that = this;
switch (_that) {
case GoogleAuthenticated():
return authenticated(_that);case GoogleRegistrationRequired():
return registrationRequired(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GoogleAuthenticated value)?  authenticated,TResult? Function( GoogleRegistrationRequired value)?  registrationRequired,}){
final _that = this;
switch (_that) {
case GoogleAuthenticated() when authenticated != null:
return authenticated(_that);case GoogleRegistrationRequired() when registrationRequired != null:
return registrationRequired(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UserModel user,  String token)?  authenticated,TResult Function( String message)?  registrationRequired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GoogleAuthenticated() when authenticated != null:
return authenticated(_that.user,_that.token);case GoogleRegistrationRequired() when registrationRequired != null:
return registrationRequired(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UserModel user,  String token)  authenticated,required TResult Function( String message)  registrationRequired,}) {final _that = this;
switch (_that) {
case GoogleAuthenticated():
return authenticated(_that.user,_that.token);case GoogleRegistrationRequired():
return registrationRequired(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UserModel user,  String token)?  authenticated,TResult? Function( String message)?  registrationRequired,}) {final _that = this;
switch (_that) {
case GoogleAuthenticated() when authenticated != null:
return authenticated(_that.user,_that.token);case GoogleRegistrationRequired() when registrationRequired != null:
return registrationRequired(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class GoogleAuthenticated implements GoogleAuthResult {
  const GoogleAuthenticated({required this.user, required this.token});
  

 final  UserModel user;
 final  String token;

/// Create a copy of GoogleAuthResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleAuthenticatedCopyWith<GoogleAuthenticated> get copyWith => _$GoogleAuthenticatedCopyWithImpl<GoogleAuthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleAuthenticated&&(identical(other.user, user) || other.user == user)&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user,token);
}

@override
String toString() {
    return 'GoogleAuthResult.authenticated(user: $user, token: $token)';
}


}

/// @nodoc
abstract mixin class $GoogleAuthenticatedCopyWith<$Res> implements $GoogleAuthResultCopyWith<$Res> {
  factory $GoogleAuthenticatedCopyWith(GoogleAuthenticated value, $Res Function(GoogleAuthenticated) _then) = _$GoogleAuthenticatedCopyWithImpl;
@useResult
$Res call({
 UserModel user, String token
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$GoogleAuthenticatedCopyWithImpl<$Res>
    implements $GoogleAuthenticatedCopyWith<$Res> {
  _$GoogleAuthenticatedCopyWithImpl(this._self, this._then);

  final GoogleAuthenticated _self;
  final $Res Function(GoogleAuthenticated) _then;

/// Create a copy of GoogleAuthResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? token = null,}) {
  return _then(GoogleAuthenticated(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of GoogleAuthResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class GoogleRegistrationRequired implements GoogleAuthResult {
  const GoogleRegistrationRequired({required this.message});
  

 final  String message;

/// Create a copy of GoogleAuthResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleRegistrationRequiredCopyWith<GoogleRegistrationRequired> get copyWith => _$GoogleRegistrationRequiredCopyWithImpl<GoogleRegistrationRequired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleRegistrationRequired&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'GoogleAuthResult.registrationRequired(message: $message)';
}


}

/// @nodoc
abstract mixin class $GoogleRegistrationRequiredCopyWith<$Res> implements $GoogleAuthResultCopyWith<$Res> {
  factory $GoogleRegistrationRequiredCopyWith(GoogleRegistrationRequired value, $Res Function(GoogleRegistrationRequired) _then) = _$GoogleRegistrationRequiredCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GoogleRegistrationRequiredCopyWithImpl<$Res>
    implements $GoogleRegistrationRequiredCopyWith<$Res> {
  _$GoogleRegistrationRequiredCopyWithImpl(this._self, this._then);

  final GoogleRegistrationRequired _self;
  final $Res Function(GoogleRegistrationRequired) _then;

/// Create a copy of GoogleAuthResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GoogleRegistrationRequired(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
