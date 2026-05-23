import 'package:injectable/injectable.dart';
import 'package:scope/features/whats_new/data/mappers/whats_new_item_mapper.dart';
import 'package:scope/features/whats_new/domain/models/whats_new_item.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetWhatsNewItemsUseCase {
  GetWhatsNewItemsUseCase(this._remoteDataSource);

  final RemoteDbDataSource _remoteDataSource;

  Future<Result<List<WhatsNewItem>>> call() async {
    try {
      final result = await _remoteDataSource.getWhatsNewItems();
      switch (result) {
        case Success(:final value):
          final items = value.items.map((dto) => dto.toDomain()).toList();
          return Success(items);
        case Failure(:final message, :final errorCode):
          LoggerService.logError(
            "Failed to fetch what's new items: $message",
          );
          return Failure(message, errorCode: errorCode);
      }
    } on Exception catch (e, stackTrace) {
      const msg = "Failed to fetch what's new items";
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
