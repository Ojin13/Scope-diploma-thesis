import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope_core/scope_core.dart';

abstract class ChecklistItemRepository extends BaseRepository<ChecklistItem> {
  // true if it flipped now, false if it was already complete
  Future<Result<bool>> markComplete(ChecklistItemType itemType);

  Future<Result<ChecklistItem?>> getByType(ChecklistItemType itemType);

  // insert baseline row without flagging it for sync upload
  Future<Result<void>> seed(ChecklistItem item);
}
