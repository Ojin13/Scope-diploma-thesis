import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/checklist/domain/usecases/get_all_checklist_items_usecase.dart';
import 'package:scope/features/checklist/domain/usecases/get_checklist_completed_usecase.dart';
import 'package:scope/features/checklist/domain/usecases/mark_checklist_complete_usecase.dart';
import 'package:scope/features/checklist/domain/usecases/seed_checklist_items_usecase.dart';

@injectable
class ChecklistFacade {
  ChecklistFacade(
    this.seedChecklistItemsUseCase,
    this.getAllChecklistItemsUseCase,
    this.completeChecklistItemUseCase,
    this.markChecklistCompleteUseCase,
    this.getChecklistCompletedUseCase,
  );

  final SeedChecklistItemsUseCase seedChecklistItemsUseCase;
  final GetAllChecklistItemsUseCase getAllChecklistItemsUseCase;
  final CompleteChecklistItemUseCase completeChecklistItemUseCase;
  final MarkChecklistCompleteUseCase markChecklistCompleteUseCase;
  final GetChecklistCompletedUseCase getChecklistCompletedUseCase;
}
