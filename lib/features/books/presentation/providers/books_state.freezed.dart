// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'books_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BooksState {

 List<Book> get books; bool get isLoading; bool get isLoadingMore; bool get hasMore; int get currentPage; String get search; BooksFilters get filters; String? get errorMessage;
/// Create a copy of BooksState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BooksStateCopyWith<BooksState> get copyWith => _$BooksStateCopyWithImpl<BooksState>(this as BooksState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BooksState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BooksState&&const DeepCollectionEquality().equals(other.books, _this.books)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.filters, _this.filters) || other.filters == _this.filters)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as BooksState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.books),_this.isLoading,_this.isLoadingMore,_this.hasMore,_this.currentPage,_this.search,_this.filters,_this.errorMessage);
}

@override
String toString() {
  final _this = this as BooksState;
  return 'BooksState(books: ${_this.books}, isLoading: ${_this.isLoading}, isLoadingMore: ${_this.isLoadingMore}, hasMore: ${_this.hasMore}, currentPage: ${_this.currentPage}, search: ${_this.search}, filters: ${_this.filters}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $BooksStateCopyWith<$Res>  {
  factory $BooksStateCopyWith(BooksState value, $Res Function(BooksState) _then) = _$BooksStateCopyWithImpl;
@useResult
$Res call({
 List<Book> books, bool isLoading, bool isLoadingMore, bool hasMore, int currentPage, String search, BooksFilters filters, String? errorMessage
});


$BooksFiltersCopyWith<$Res> get filters;

}
/// @nodoc
class _$BooksStateCopyWithImpl<$Res>
    implements $BooksStateCopyWith<$Res> {
  _$BooksStateCopyWithImpl(this._self, this._then);

  final BooksState _self;
  final $Res Function(BooksState) _then;

/// Create a copy of BooksState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? books = null,Object? isLoading = null,Object? isLoadingMore = null,Object? hasMore = null,Object? currentPage = null,Object? search = null,Object? filters = null,Object? errorMessage = freezed,}) {
  return _then(BooksState(
books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<Book>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as BooksFilters,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BooksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BooksFiltersCopyWith<$Res> get filters {
  
  return $BooksFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// Adds pattern-matching-related methods to [BooksState].
extension BooksStatePatterns on BooksState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BooksState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BooksState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BooksState value)  $default,){
final _that = this;
switch (_that) {
case _BooksState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BooksState value)?  $default,){
final _that = this;
switch (_that) {
case _BooksState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Book> books,  bool isLoading,  bool isLoadingMore,  bool hasMore,  int currentPage,  String search,  BooksFilters filters,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BooksState() when $default != null:
return $default(_that.books,_that.isLoading,_that.isLoadingMore,_that.hasMore,_that.currentPage,_that.search,_that.filters,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Book> books,  bool isLoading,  bool isLoadingMore,  bool hasMore,  int currentPage,  String search,  BooksFilters filters,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _BooksState():
return $default(_that.books,_that.isLoading,_that.isLoadingMore,_that.hasMore,_that.currentPage,_that.search,_that.filters,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Book> books,  bool isLoading,  bool isLoadingMore,  bool hasMore,  int currentPage,  String search,  BooksFilters filters,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _BooksState() when $default != null:
return $default(_that.books,_that.isLoading,_that.isLoadingMore,_that.hasMore,_that.currentPage,_that.search,_that.filters,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _BooksState implements BooksState {
  const _BooksState({ List<Book> books = const [], this.isLoading = false, this.isLoadingMore = false, this.hasMore = false, this.currentPage = 1, this.search = '', this.filters = const BooksFilters(), this.errorMessage}): _books = books;
  

 final  List<Book> _books;
@override@JsonKey() List<Book> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  String search;
@override@JsonKey() final  BooksFilters filters;
@override final  String? errorMessage;

/// Create a copy of BooksState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BooksStateCopyWith<_BooksState> get copyWith => __$BooksStateCopyWithImpl<_BooksState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BooksState&&const DeepCollectionEquality().equals(other.books, _books)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.search, search) || other.search == search)&&(identical(other.filters, filters) || other.filters == filters)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_books),isLoading,isLoadingMore,hasMore,currentPage,search,filters,errorMessage);
}

@override
String toString() {
    return 'BooksState(books: $books, isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasMore: $hasMore, currentPage: $currentPage, search: $search, filters: $filters, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$BooksStateCopyWith<$Res> implements $BooksStateCopyWith<$Res> {
  factory _$BooksStateCopyWith(_BooksState value, $Res Function(_BooksState) _then) = __$BooksStateCopyWithImpl;
@override @useResult
$Res call({
 List<Book> books, bool isLoading, bool isLoadingMore, bool hasMore, int currentPage, String search, BooksFilters filters, String? errorMessage
});


@override $BooksFiltersCopyWith<$Res> get filters;

}
/// @nodoc
class __$BooksStateCopyWithImpl<$Res>
    implements _$BooksStateCopyWith<$Res> {
  __$BooksStateCopyWithImpl(this._self, this._then);

  final _BooksState _self;
  final $Res Function(_BooksState) _then;

/// Create a copy of BooksState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? books = null,Object? isLoading = null,Object? isLoadingMore = null,Object? hasMore = null,Object? currentPage = null,Object? search = null,Object? filters = null,Object? errorMessage = freezed,}) {
  return _then(_BooksState(
books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<Book>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as BooksFilters,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BooksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BooksFiltersCopyWith<$Res> get filters {
  
  return $BooksFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}

// dart format on
