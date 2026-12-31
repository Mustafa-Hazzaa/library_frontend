import 'package:dio/dio.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../domain/entities/paginated_result.dart';
import '../../domain/entities/support_conversation.dart';
import '../../domain/entities/support_message.dart';
import '../../domain/repositories/support_repository.dart';
import '../data_source/support_remote_data_source.dart';

class SupportRepositoryImpl implements SupportRepository {
  const SupportRepositoryImpl({required this._remoteDataSource});

  final SupportRemoteDataSource _remoteDataSource;

  Future<T> _guard<T>(Future<T> Function() job) async {
    try {
      return await job();
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }

  @override
  Future<SupportConversation> openConversation() => _guard(() async {
    final result = await _remoteDataSource.openConversation();
    return result.toEntity();
  });

   @override
  Future<PaginatedResult<SupportMessage>> getMessages(
    int conversationId, {
    int page = 1,
  }) => _guard(() async {
    final result = await _remoteDataSource.getMessages(
      conversationId,
      page: page,
    );

    return PaginatedResult<SupportMessage>(
      items: result.data
          .map((message) => message.toEntity())
          .toList(),
      currentPage: result.currentPage,
      lastPage: result.lastPage,
    );
  });

  @override
  Future<SupportMessage> sendMessage(int conversationId, String message) =>
      _guard(() async {
        final result = await _remoteDataSource.sendMessage(
          conversationId,
          message,
        );

        return result.toEntity();
      });

  @override
  Future<void> markAsRead(int conversationId) =>
      _guard(() => _remoteDataSource.markAsRead(conversationId));

  @override
  Future<PaginatedResult<SupportConversation>> getAdminConversations({
    int page = 1,
  }) => _guard(() async {
    final result = await _remoteDataSource.getAdminConversations(page: page);

    return PaginatedResult<SupportConversation>(
      items: result.data.map((model) => model.toEntity()).toList(),
      currentPage: result.currentPage,
      lastPage: result.lastPage,
    );
  });
}
