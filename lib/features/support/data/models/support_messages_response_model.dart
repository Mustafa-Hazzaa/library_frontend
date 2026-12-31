import 'package:freezed_annotation/freezed_annotation.dart';

import 'support_message_model.dart';

part 'support_messages_response_model.freezed.dart';
part 'support_messages_response_model.g.dart';

@freezed
abstract class SupportMessagesResponseModel
    with _$SupportMessagesResponseModel {
  const factory SupportMessagesResponseModel({
    required List<SupportMessageModel> data,

    @JsonKey(name: 'current_page')
    required int currentPage,

    @JsonKey(name: 'last_page')
    required int lastPage,

    @JsonKey(name: 'per_page')
    required int perPage,

    required int total,
  }) = _SupportMessagesResponseModel;

  factory SupportMessagesResponseModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$SupportMessagesResponseModelFromJson(json);
}