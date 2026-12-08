// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'books_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BooksResponseModel _$BooksResponseModelFromJson(Map<String, dynamic> json) =>
    _BooksResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => BookModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      links: BooksPaginationLinksModel.fromJson(
        json['links'] as Map<String, dynamic>,
      ),
      meta: BooksPaginationMetaModel.fromJson(
        json['meta'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$BooksResponseModelToJson(_BooksResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'links': instance.links,
      'meta': instance.meta,
    };

_BooksPaginationLinksModel _$BooksPaginationLinksModelFromJson(
  Map<String, dynamic> json,
) => _BooksPaginationLinksModel(
  first: json['first'] as String?,
  last: json['last'] as String?,
  prev: json['prev'] as String?,
  next: json['next'] as String?,
);

Map<String, dynamic> _$BooksPaginationLinksModelToJson(
  _BooksPaginationLinksModel instance,
) => <String, dynamic>{
  'first': instance.first,
  'last': instance.last,
  'prev': instance.prev,
  'next': instance.next,
};

_BooksPaginationMetaModel _$BooksPaginationMetaModelFromJson(
  Map<String, dynamic> json,
) => _BooksPaginationMetaModel(
  currentPage: (json['current_page'] as num).toInt(),
  from: (json['from'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num).toInt(),
  links:
      (json['links'] as List<dynamic>?)
          ?.map(
            (e) => BooksPaginationMetaLinkModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const [],
  path: json['path'] as String,
  perPage: (json['per_page'] as num).toInt(),
  to: (json['to'] as num?)?.toInt(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$BooksPaginationMetaModelToJson(
  _BooksPaginationMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'from': instance.from,
  'last_page': instance.lastPage,
  'links': instance.links,
  'path': instance.path,
  'per_page': instance.perPage,
  'to': instance.to,
  'total': instance.total,
};

_BooksPaginationMetaLinkModel _$BooksPaginationMetaLinkModelFromJson(
  Map<String, dynamic> json,
) => _BooksPaginationMetaLinkModel(
  url: json['url'] as String?,
  label: json['label'] as String,
  page: (json['page'] as num?)?.toInt(),
  active: json['active'] as bool,
);

Map<String, dynamic> _$BooksPaginationMetaLinkModelToJson(
  _BooksPaginationMetaLinkModel instance,
) => <String, dynamic>{
  'url': instance.url,
  'label': instance.label,
  'page': instance.page,
  'active': instance.active,
};
