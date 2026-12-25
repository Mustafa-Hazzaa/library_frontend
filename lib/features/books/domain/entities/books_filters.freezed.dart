// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'books_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BooksFilters {

 Set<String> get genres; bool get favoritesOnly; double get minRating;
/// Create a copy of BooksFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BooksFiltersCopyWith<BooksFilters> get copyWith => _$BooksFiltersCopyWithImpl<BooksFilters>(this as BooksFilters, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BooksFilters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BooksFilters&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&(identical(other.favoritesOnly, _this.favoritesOnly) || other.favoritesOnly == _this.favoritesOnly)&&(identical(other.minRating, _this.minRating) || other.minRating == _this.minRating));
}


@override
int get hashCode {
  final _this = this as BooksFilters;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.genres),_this.favoritesOnly,_this.minRating);
}

@override
String toString() {
  final _this = this as BooksFilters;
  return 'BooksFilters(genres: ${_this.genres}, favoritesOnly: ${_this.favoritesOnly}, minRating: ${_this.minRating})';
}


}

/// @nodoc
abstract mixin class $BooksFiltersCopyWith<$Res>  {
  factory $BooksFiltersCopyWith(BooksFilters value, $Res Function(BooksFilters) _then) = _$BooksFiltersCopyWithImpl;
@useResult
$Res call({
 Set<String> genres, bool favoritesOnly, double minRating
});




}
/// @nodoc
class _$BooksFiltersCopyWithImpl<$Res>
    implements $BooksFiltersCopyWith<$Res> {
  _$BooksFiltersCopyWithImpl(this._self, this._then);

  final BooksFilters _self;
  final $Res Function(BooksFilters) _then;

/// Create a copy of BooksFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? genres = null,Object? favoritesOnly = null,Object? minRating = null,}) {
  return _then(BooksFilters(
genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as Set<String>,favoritesOnly: null == favoritesOnly ? _self.favoritesOnly : favoritesOnly // ignore: cast_nullable_to_non_nullable
as bool,minRating: null == minRating ? _self.minRating : minRating // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [BooksFilters].
extension BooksFiltersPatterns on BooksFilters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BooksFilters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BooksFilters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BooksFilters value)  $default,){
final _that = this;
switch (_that) {
case _BooksFilters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BooksFilters value)?  $default,){
final _that = this;
switch (_that) {
case _BooksFilters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<String> genres,  bool favoritesOnly,  double minRating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BooksFilters() when $default != null:
return $default(_that.genres,_that.favoritesOnly,_that.minRating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<String> genres,  bool favoritesOnly,  double minRating)  $default,) {final _that = this;
switch (_that) {
case _BooksFilters():
return $default(_that.genres,_that.favoritesOnly,_that.minRating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<String> genres,  bool favoritesOnly,  double minRating)?  $default,) {final _that = this;
switch (_that) {
case _BooksFilters() when $default != null:
return $default(_that.genres,_that.favoritesOnly,_that.minRating);case _:
  return null;

}
}

}

/// @nodoc


class _BooksFilters extends BooksFilters {
  const _BooksFilters({ Set<String> genres = const <String>{}, this.favoritesOnly = false, this.minRating = 0.0}): _genres = genres,super._();
  

 final  Set<String> _genres;
@override@JsonKey() Set<String> get genres {
  if (_genres is EqualUnmodifiableSetView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_genres);
}

@override@JsonKey() final  bool favoritesOnly;
@override@JsonKey() final  double minRating;

/// Create a copy of BooksFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BooksFiltersCopyWith<_BooksFilters> get copyWith => __$BooksFiltersCopyWithImpl<_BooksFilters>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BooksFilters&&const DeepCollectionEquality().equals(other.genres, _genres)&&(identical(other.favoritesOnly, favoritesOnly) || other.favoritesOnly == favoritesOnly)&&(identical(other.minRating, minRating) || other.minRating == minRating));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_genres),favoritesOnly,minRating);
}

@override
String toString() {
    return 'BooksFilters(genres: $genres, favoritesOnly: $favoritesOnly, minRating: $minRating)';
}


}

/// @nodoc
abstract mixin class _$BooksFiltersCopyWith<$Res> implements $BooksFiltersCopyWith<$Res> {
  factory _$BooksFiltersCopyWith(_BooksFilters value, $Res Function(_BooksFilters) _then) = __$BooksFiltersCopyWithImpl;
@override @useResult
$Res call({
 Set<String> genres, bool favoritesOnly, double minRating
});




}
/// @nodoc
class __$BooksFiltersCopyWithImpl<$Res>
    implements _$BooksFiltersCopyWith<$Res> {
  __$BooksFiltersCopyWithImpl(this._self, this._then);

  final _BooksFilters _self;
  final $Res Function(_BooksFilters) _then;

/// Create a copy of BooksFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? genres = null,Object? favoritesOnly = null,Object? minRating = null,}) {
  return _then(_BooksFilters(
genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as Set<String>,favoritesOnly: null == favoritesOnly ? _self.favoritesOnly : favoritesOnly // ignore: cast_nullable_to_non_nullable
as bool,minRating: null == minRating ? _self.minRating : minRating // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
