// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'books_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BooksResponseModel {

 List<BookModel> get data; BooksPaginationLinksModel get links; BooksPaginationMetaModel get meta;
/// Create a copy of BooksResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BooksResponseModelCopyWith<BooksResponseModel> get copyWith => _$BooksResponseModelCopyWithImpl<BooksResponseModel>(this as BooksResponseModel, _$identity);

  /// Serializes this BooksResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BooksResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BooksResponseModel&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.links, _this.links) || other.links == _this.links)&&(identical(other.meta, _this.meta) || other.meta == _this.meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BooksResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data),_this.links,_this.meta);
}

@override
String toString() {
  final _this = this as BooksResponseModel;
  return 'BooksResponseModel(data: ${_this.data}, links: ${_this.links}, meta: ${_this.meta})';
}


}

/// @nodoc
abstract mixin class $BooksResponseModelCopyWith<$Res>  {
  factory $BooksResponseModelCopyWith(BooksResponseModel value, $Res Function(BooksResponseModel) _then) = _$BooksResponseModelCopyWithImpl;
@useResult
$Res call({
 List<BookModel> data, BooksPaginationLinksModel links, BooksPaginationMetaModel meta
});


$BooksPaginationLinksModelCopyWith<$Res> get links;$BooksPaginationMetaModelCopyWith<$Res> get meta;

}
/// @nodoc
class _$BooksResponseModelCopyWithImpl<$Res>
    implements $BooksResponseModelCopyWith<$Res> {
  _$BooksResponseModelCopyWithImpl(this._self, this._then);

  final BooksResponseModel _self;
  final $Res Function(BooksResponseModel) _then;

/// Create a copy of BooksResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? links = null,Object? meta = null,}) {
  return _then(BooksResponseModel(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<BookModel>,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as BooksPaginationLinksModel,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as BooksPaginationMetaModel,
  ));
}
/// Create a copy of BooksResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BooksPaginationLinksModelCopyWith<$Res> get links {
  
  return $BooksPaginationLinksModelCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}/// Create a copy of BooksResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BooksPaginationMetaModelCopyWith<$Res> get meta {
  
  return $BooksPaginationMetaModelCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [BooksResponseModel].
extension BooksResponseModelPatterns on BooksResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BooksResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BooksResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BooksResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _BooksResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BooksResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _BooksResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BookModel> data,  BooksPaginationLinksModel links,  BooksPaginationMetaModel meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BooksResponseModel() when $default != null:
return $default(_that.data,_that.links,_that.meta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BookModel> data,  BooksPaginationLinksModel links,  BooksPaginationMetaModel meta)  $default,) {final _that = this;
switch (_that) {
case _BooksResponseModel():
return $default(_that.data,_that.links,_that.meta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BookModel> data,  BooksPaginationLinksModel links,  BooksPaginationMetaModel meta)?  $default,) {final _that = this;
switch (_that) {
case _BooksResponseModel() when $default != null:
return $default(_that.data,_that.links,_that.meta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BooksResponseModel implements BooksResponseModel {
  const _BooksResponseModel({required  List<BookModel> data, required this.links, required this.meta}): _data = data;
  factory _BooksResponseModel.fromJson(Map<String, dynamic> json) => _$BooksResponseModelFromJson(json);

 final  List<BookModel> _data;
@override List<BookModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  BooksPaginationLinksModel links;
@override final  BooksPaginationMetaModel meta;

/// Create a copy of BooksResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BooksResponseModelCopyWith<_BooksResponseModel> get copyWith => __$BooksResponseModelCopyWithImpl<_BooksResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BooksResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BooksResponseModel&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.links, links) || other.links == links)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),links,meta);
}

@override
String toString() {
    return 'BooksResponseModel(data: $data, links: $links, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$BooksResponseModelCopyWith<$Res> implements $BooksResponseModelCopyWith<$Res> {
  factory _$BooksResponseModelCopyWith(_BooksResponseModel value, $Res Function(_BooksResponseModel) _then) = __$BooksResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<BookModel> data, BooksPaginationLinksModel links, BooksPaginationMetaModel meta
});


@override $BooksPaginationLinksModelCopyWith<$Res> get links;@override $BooksPaginationMetaModelCopyWith<$Res> get meta;

}
/// @nodoc
class __$BooksResponseModelCopyWithImpl<$Res>
    implements _$BooksResponseModelCopyWith<$Res> {
  __$BooksResponseModelCopyWithImpl(this._self, this._then);

  final _BooksResponseModel _self;
  final $Res Function(_BooksResponseModel) _then;

/// Create a copy of BooksResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? links = null,Object? meta = null,}) {
  return _then(_BooksResponseModel(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<BookModel>,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as BooksPaginationLinksModel,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as BooksPaginationMetaModel,
  ));
}

/// Create a copy of BooksResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BooksPaginationLinksModelCopyWith<$Res> get links {
  
  return $BooksPaginationLinksModelCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}/// Create a copy of BooksResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BooksPaginationMetaModelCopyWith<$Res> get meta {
  
  return $BooksPaginationMetaModelCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// @nodoc
mixin _$BooksPaginationLinksModel {

 String? get first; String? get last; String? get prev; String? get next;
/// Create a copy of BooksPaginationLinksModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BooksPaginationLinksModelCopyWith<BooksPaginationLinksModel> get copyWith => _$BooksPaginationLinksModelCopyWithImpl<BooksPaginationLinksModel>(this as BooksPaginationLinksModel, _$identity);

  /// Serializes this BooksPaginationLinksModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BooksPaginationLinksModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BooksPaginationLinksModel&&(identical(other.first, _this.first) || other.first == _this.first)&&(identical(other.last, _this.last) || other.last == _this.last)&&(identical(other.prev, _this.prev) || other.prev == _this.prev)&&(identical(other.next, _this.next) || other.next == _this.next));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BooksPaginationLinksModel;
  return Object.hash(runtimeType,_this.first,_this.last,_this.prev,_this.next);
}

@override
String toString() {
  final _this = this as BooksPaginationLinksModel;
  return 'BooksPaginationLinksModel(first: ${_this.first}, last: ${_this.last}, prev: ${_this.prev}, next: ${_this.next})';
}


}

/// @nodoc
abstract mixin class $BooksPaginationLinksModelCopyWith<$Res>  {
  factory $BooksPaginationLinksModelCopyWith(BooksPaginationLinksModel value, $Res Function(BooksPaginationLinksModel) _then) = _$BooksPaginationLinksModelCopyWithImpl;
@useResult
$Res call({
 String? first, String? last, String? prev, String? next
});




}
/// @nodoc
class _$BooksPaginationLinksModelCopyWithImpl<$Res>
    implements $BooksPaginationLinksModelCopyWith<$Res> {
  _$BooksPaginationLinksModelCopyWithImpl(this._self, this._then);

  final BooksPaginationLinksModel _self;
  final $Res Function(BooksPaginationLinksModel) _then;

/// Create a copy of BooksPaginationLinksModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? first = freezed,Object? last = freezed,Object? prev = freezed,Object? next = freezed,}) {
  return _then(BooksPaginationLinksModel(
first: freezed == first ? _self.first : first // ignore: cast_nullable_to_non_nullable
as String?,last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as String?,prev: freezed == prev ? _self.prev : prev // ignore: cast_nullable_to_non_nullable
as String?,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BooksPaginationLinksModel].
extension BooksPaginationLinksModelPatterns on BooksPaginationLinksModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BooksPaginationLinksModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BooksPaginationLinksModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BooksPaginationLinksModel value)  $default,){
final _that = this;
switch (_that) {
case _BooksPaginationLinksModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BooksPaginationLinksModel value)?  $default,){
final _that = this;
switch (_that) {
case _BooksPaginationLinksModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? first,  String? last,  String? prev,  String? next)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BooksPaginationLinksModel() when $default != null:
return $default(_that.first,_that.last,_that.prev,_that.next);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? first,  String? last,  String? prev,  String? next)  $default,) {final _that = this;
switch (_that) {
case _BooksPaginationLinksModel():
return $default(_that.first,_that.last,_that.prev,_that.next);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? first,  String? last,  String? prev,  String? next)?  $default,) {final _that = this;
switch (_that) {
case _BooksPaginationLinksModel() when $default != null:
return $default(_that.first,_that.last,_that.prev,_that.next);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BooksPaginationLinksModel implements BooksPaginationLinksModel {
  const _BooksPaginationLinksModel({this.first, this.last, this.prev, this.next});
  factory _BooksPaginationLinksModel.fromJson(Map<String, dynamic> json) => _$BooksPaginationLinksModelFromJson(json);

@override final  String? first;
@override final  String? last;
@override final  String? prev;
@override final  String? next;

/// Create a copy of BooksPaginationLinksModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BooksPaginationLinksModelCopyWith<_BooksPaginationLinksModel> get copyWith => __$BooksPaginationLinksModelCopyWithImpl<_BooksPaginationLinksModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BooksPaginationLinksModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BooksPaginationLinksModel&&(identical(other.first, first) || other.first == first)&&(identical(other.last, last) || other.last == last)&&(identical(other.prev, prev) || other.prev == prev)&&(identical(other.next, next) || other.next == next));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,first,last,prev,next);
}

@override
String toString() {
    return 'BooksPaginationLinksModel(first: $first, last: $last, prev: $prev, next: $next)';
}


}

/// @nodoc
abstract mixin class _$BooksPaginationLinksModelCopyWith<$Res> implements $BooksPaginationLinksModelCopyWith<$Res> {
  factory _$BooksPaginationLinksModelCopyWith(_BooksPaginationLinksModel value, $Res Function(_BooksPaginationLinksModel) _then) = __$BooksPaginationLinksModelCopyWithImpl;
@override @useResult
$Res call({
 String? first, String? last, String? prev, String? next
});




}
/// @nodoc
class __$BooksPaginationLinksModelCopyWithImpl<$Res>
    implements _$BooksPaginationLinksModelCopyWith<$Res> {
  __$BooksPaginationLinksModelCopyWithImpl(this._self, this._then);

  final _BooksPaginationLinksModel _self;
  final $Res Function(_BooksPaginationLinksModel) _then;

/// Create a copy of BooksPaginationLinksModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? first = freezed,Object? last = freezed,Object? prev = freezed,Object? next = freezed,}) {
  return _then(_BooksPaginationLinksModel(
first: freezed == first ? _self.first : first // ignore: cast_nullable_to_non_nullable
as String?,last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as String?,prev: freezed == prev ? _self.prev : prev // ignore: cast_nullable_to_non_nullable
as String?,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BooksPaginationMetaModel {

@JsonKey(name: 'current_page') int get currentPage; int? get from;@JsonKey(name: 'last_page') int get lastPage; List<BooksPaginationMetaLinkModel> get links; String get path;@JsonKey(name: 'per_page') int get perPage; int? get to; int get total;
/// Create a copy of BooksPaginationMetaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BooksPaginationMetaModelCopyWith<BooksPaginationMetaModel> get copyWith => _$BooksPaginationMetaModelCopyWithImpl<BooksPaginationMetaModel>(this as BooksPaginationMetaModel, _$identity);

  /// Serializes this BooksPaginationMetaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BooksPaginationMetaModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BooksPaginationMetaModel&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&const DeepCollectionEquality().equals(other.links, _this.links)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.perPage, _this.perPage) || other.perPage == _this.perPage)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BooksPaginationMetaModel;
  return Object.hash(runtimeType,_this.currentPage,_this.from,_this.lastPage,const DeepCollectionEquality().hash(_this.links),_this.path,_this.perPage,_this.to,_this.total);
}

@override
String toString() {
  final _this = this as BooksPaginationMetaModel;
  return 'BooksPaginationMetaModel(currentPage: ${_this.currentPage}, from: ${_this.from}, lastPage: ${_this.lastPage}, links: ${_this.links}, path: ${_this.path}, perPage: ${_this.perPage}, to: ${_this.to}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $BooksPaginationMetaModelCopyWith<$Res>  {
  factory $BooksPaginationMetaModelCopyWith(BooksPaginationMetaModel value, $Res Function(BooksPaginationMetaModel) _then) = _$BooksPaginationMetaModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_page') int currentPage, int? from,@JsonKey(name: 'last_page') int lastPage, List<BooksPaginationMetaLinkModel> links, String path,@JsonKey(name: 'per_page') int perPage, int? to, int total
});




}
/// @nodoc
class _$BooksPaginationMetaModelCopyWithImpl<$Res>
    implements $BooksPaginationMetaModelCopyWith<$Res> {
  _$BooksPaginationMetaModelCopyWithImpl(this._self, this._then);

  final BooksPaginationMetaModel _self;
  final $Res Function(BooksPaginationMetaModel) _then;

/// Create a copy of BooksPaginationMetaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPage = null,Object? from = freezed,Object? lastPage = null,Object? links = null,Object? path = null,Object? perPage = null,Object? to = freezed,Object? total = null,}) {
  return _then(BooksPaginationMetaModel(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as int?,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as List<BooksPaginationMetaLinkModel>,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as int?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BooksPaginationMetaModel].
extension BooksPaginationMetaModelPatterns on BooksPaginationMetaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BooksPaginationMetaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BooksPaginationMetaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BooksPaginationMetaModel value)  $default,){
final _that = this;
switch (_that) {
case _BooksPaginationMetaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BooksPaginationMetaModel value)?  $default,){
final _that = this;
switch (_that) {
case _BooksPaginationMetaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_page')  int currentPage,  int? from, @JsonKey(name: 'last_page')  int lastPage,  List<BooksPaginationMetaLinkModel> links,  String path, @JsonKey(name: 'per_page')  int perPage,  int? to,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BooksPaginationMetaModel() when $default != null:
return $default(_that.currentPage,_that.from,_that.lastPage,_that.links,_that.path,_that.perPage,_that.to,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_page')  int currentPage,  int? from, @JsonKey(name: 'last_page')  int lastPage,  List<BooksPaginationMetaLinkModel> links,  String path, @JsonKey(name: 'per_page')  int perPage,  int? to,  int total)  $default,) {final _that = this;
switch (_that) {
case _BooksPaginationMetaModel():
return $default(_that.currentPage,_that.from,_that.lastPage,_that.links,_that.path,_that.perPage,_that.to,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_page')  int currentPage,  int? from, @JsonKey(name: 'last_page')  int lastPage,  List<BooksPaginationMetaLinkModel> links,  String path, @JsonKey(name: 'per_page')  int perPage,  int? to,  int total)?  $default,) {final _that = this;
switch (_that) {
case _BooksPaginationMetaModel() when $default != null:
return $default(_that.currentPage,_that.from,_that.lastPage,_that.links,_that.path,_that.perPage,_that.to,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BooksPaginationMetaModel implements BooksPaginationMetaModel {
  const _BooksPaginationMetaModel({@JsonKey(name: 'current_page') required this.currentPage, this.from, @JsonKey(name: 'last_page') required this.lastPage,  List<BooksPaginationMetaLinkModel> links = const [], required this.path, @JsonKey(name: 'per_page') required this.perPage, this.to, required this.total}): _links = links;
  factory _BooksPaginationMetaModel.fromJson(Map<String, dynamic> json) => _$BooksPaginationMetaModelFromJson(json);

@override@JsonKey(name: 'current_page') final  int currentPage;
@override final  int? from;
@override@JsonKey(name: 'last_page') final  int lastPage;
 final  List<BooksPaginationMetaLinkModel> _links;
@override@JsonKey() List<BooksPaginationMetaLinkModel> get links {
  if (_links is EqualUnmodifiableListView) return _links;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_links);
}

@override final  String path;
@override@JsonKey(name: 'per_page') final  int perPage;
@override final  int? to;
@override final  int total;

/// Create a copy of BooksPaginationMetaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BooksPaginationMetaModelCopyWith<_BooksPaginationMetaModel> get copyWith => __$BooksPaginationMetaModelCopyWithImpl<_BooksPaginationMetaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BooksPaginationMetaModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BooksPaginationMetaModel&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.from, from) || other.from == from)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&const DeepCollectionEquality().equals(other.links, _links)&&(identical(other.path, path) || other.path == path)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.to, to) || other.to == to)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currentPage,from,lastPage,const DeepCollectionEquality().hash(_links),path,perPage,to,total);
}

@override
String toString() {
    return 'BooksPaginationMetaModel(currentPage: $currentPage, from: $from, lastPage: $lastPage, links: $links, path: $path, perPage: $perPage, to: $to, total: $total)';
}


}

/// @nodoc
abstract mixin class _$BooksPaginationMetaModelCopyWith<$Res> implements $BooksPaginationMetaModelCopyWith<$Res> {
  factory _$BooksPaginationMetaModelCopyWith(_BooksPaginationMetaModel value, $Res Function(_BooksPaginationMetaModel) _then) = __$BooksPaginationMetaModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_page') int currentPage, int? from,@JsonKey(name: 'last_page') int lastPage, List<BooksPaginationMetaLinkModel> links, String path,@JsonKey(name: 'per_page') int perPage, int? to, int total
});




}
/// @nodoc
class __$BooksPaginationMetaModelCopyWithImpl<$Res>
    implements _$BooksPaginationMetaModelCopyWith<$Res> {
  __$BooksPaginationMetaModelCopyWithImpl(this._self, this._then);

  final _BooksPaginationMetaModel _self;
  final $Res Function(_BooksPaginationMetaModel) _then;

/// Create a copy of BooksPaginationMetaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPage = null,Object? from = freezed,Object? lastPage = null,Object? links = null,Object? path = null,Object? perPage = null,Object? to = freezed,Object? total = null,}) {
  return _then(_BooksPaginationMetaModel(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as int?,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,links: null == links ? _self._links : links // ignore: cast_nullable_to_non_nullable
as List<BooksPaginationMetaLinkModel>,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as int?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BooksPaginationMetaLinkModel {

 String? get url; String get label; int? get page; bool get active;
/// Create a copy of BooksPaginationMetaLinkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BooksPaginationMetaLinkModelCopyWith<BooksPaginationMetaLinkModel> get copyWith => _$BooksPaginationMetaLinkModelCopyWithImpl<BooksPaginationMetaLinkModel>(this as BooksPaginationMetaLinkModel, _$identity);

  /// Serializes this BooksPaginationMetaLinkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BooksPaginationMetaLinkModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BooksPaginationMetaLinkModel&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BooksPaginationMetaLinkModel;
  return Object.hash(runtimeType,_this.url,_this.label,_this.page,_this.active);
}

@override
String toString() {
  final _this = this as BooksPaginationMetaLinkModel;
  return 'BooksPaginationMetaLinkModel(url: ${_this.url}, label: ${_this.label}, page: ${_this.page}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $BooksPaginationMetaLinkModelCopyWith<$Res>  {
  factory $BooksPaginationMetaLinkModelCopyWith(BooksPaginationMetaLinkModel value, $Res Function(BooksPaginationMetaLinkModel) _then) = _$BooksPaginationMetaLinkModelCopyWithImpl;
@useResult
$Res call({
 String? url, String label, int? page, bool active
});




}
/// @nodoc
class _$BooksPaginationMetaLinkModelCopyWithImpl<$Res>
    implements $BooksPaginationMetaLinkModelCopyWith<$Res> {
  _$BooksPaginationMetaLinkModelCopyWithImpl(this._self, this._then);

  final BooksPaginationMetaLinkModel _self;
  final $Res Function(BooksPaginationMetaLinkModel) _then;

/// Create a copy of BooksPaginationMetaLinkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = freezed,Object? label = null,Object? page = freezed,Object? active = null,}) {
  return _then(BooksPaginationMetaLinkModel(
url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BooksPaginationMetaLinkModel].
extension BooksPaginationMetaLinkModelPatterns on BooksPaginationMetaLinkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BooksPaginationMetaLinkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BooksPaginationMetaLinkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BooksPaginationMetaLinkModel value)  $default,){
final _that = this;
switch (_that) {
case _BooksPaginationMetaLinkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BooksPaginationMetaLinkModel value)?  $default,){
final _that = this;
switch (_that) {
case _BooksPaginationMetaLinkModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? url,  String label,  int? page,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BooksPaginationMetaLinkModel() when $default != null:
return $default(_that.url,_that.label,_that.page,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? url,  String label,  int? page,  bool active)  $default,) {final _that = this;
switch (_that) {
case _BooksPaginationMetaLinkModel():
return $default(_that.url,_that.label,_that.page,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? url,  String label,  int? page,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _BooksPaginationMetaLinkModel() when $default != null:
return $default(_that.url,_that.label,_that.page,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BooksPaginationMetaLinkModel implements BooksPaginationMetaLinkModel {
  const _BooksPaginationMetaLinkModel({this.url, required this.label, this.page, required this.active});
  factory _BooksPaginationMetaLinkModel.fromJson(Map<String, dynamic> json) => _$BooksPaginationMetaLinkModelFromJson(json);

@override final  String? url;
@override final  String label;
@override final  int? page;
@override final  bool active;

/// Create a copy of BooksPaginationMetaLinkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BooksPaginationMetaLinkModelCopyWith<_BooksPaginationMetaLinkModel> get copyWith => __$BooksPaginationMetaLinkModelCopyWithImpl<_BooksPaginationMetaLinkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BooksPaginationMetaLinkModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BooksPaginationMetaLinkModel&&(identical(other.url, url) || other.url == url)&&(identical(other.label, label) || other.label == label)&&(identical(other.page, page) || other.page == page)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,label,page,active);
}

@override
String toString() {
    return 'BooksPaginationMetaLinkModel(url: $url, label: $label, page: $page, active: $active)';
}


}

/// @nodoc
abstract mixin class _$BooksPaginationMetaLinkModelCopyWith<$Res> implements $BooksPaginationMetaLinkModelCopyWith<$Res> {
  factory _$BooksPaginationMetaLinkModelCopyWith(_BooksPaginationMetaLinkModel value, $Res Function(_BooksPaginationMetaLinkModel) _then) = __$BooksPaginationMetaLinkModelCopyWithImpl;
@override @useResult
$Res call({
 String? url, String label, int? page, bool active
});




}
/// @nodoc
class __$BooksPaginationMetaLinkModelCopyWithImpl<$Res>
    implements _$BooksPaginationMetaLinkModelCopyWith<$Res> {
  __$BooksPaginationMetaLinkModelCopyWithImpl(this._self, this._then);

  final _BooksPaginationMetaLinkModel _self;
  final $Res Function(_BooksPaginationMetaLinkModel) _then;

/// Create a copy of BooksPaginationMetaLinkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = freezed,Object? label = null,Object? page = freezed,Object? active = null,}) {
  return _then(_BooksPaginationMetaLinkModel(
url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
