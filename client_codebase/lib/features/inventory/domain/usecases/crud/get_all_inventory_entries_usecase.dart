import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllInventoryEntriesUseCase
    implements UseCase<Stream<List<InventoryEntry>>, NoParams> {
  GetAllInventoryEntriesUseCase(this._inventoryRepository);

  final InventoryRepository _inventoryRepository;

  @override
  Future<Result<Stream<List<InventoryEntry>>>> call(NoParams params) async {
    try {
      return _inventoryRepository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch inventory entries';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
