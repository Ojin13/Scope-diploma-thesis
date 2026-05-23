import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/checklist/domain/repository/checklist_item_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllChecklistItemsUseCase
    implements SyncUseCase<Stream<List<ChecklistItem>>, NoParams> {
  GetAllChecklistItemsUseCase(this._checklistItemRepository);

  final ChecklistItemRepository _checklistItemRepository;

  @override
  Result<Stream<List<ChecklistItem>>> call(NoParams _) {
    try {
      return _checklistItemRepository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch checklist items';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
