import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_next_sub_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_next_sub_goal_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// returns the parent to recurse on when its children are all done.
// a return value avoids a circular DI that a callback would create.
@injectable
class HandleGoalPostCompletionUseCase {
  HandleGoalPostCompletionUseCase(
    this._goalRepository,
    this._premadeGoalRepository,
    this._earlySubGoalUnlockService,
    this._createNextSubGoalUseCase,
  );

  final GoalRepository _goalRepository;
  final PremadeGoalRepository _premadeGoalRepository;
  final EarlySubGoalUnlockService _earlySubGoalUnlockService;
  final CreateNextSubGoalUseCase _createNextSubGoalUseCase;

  Future<Goal?> call({
    required Goal completedGoal,
    required Goal parentGoal,
  }) async {
    LoggerService.logDebug(
      'HandleGoalPostCompletionUseCase: handling post-completion '
      'completed=${completedGoal.id} parent=${parentGoal.id} '
      'allowUnordered=${parentGoal.allowUnorderedCompletion}',
    );
    await _createNextSibling(
      completedGoal: completedGoal,
      parentGoal: parentGoal,
    );

    return _findParentToAutoComplete(parentGoal: parentGoal);
  }

  Future<void> _createNextSibling({
    required Goal completedGoal,
    required Goal parentGoal,
  }) async {
    if (parentGoal.allowUnorderedCompletion) return;
    if (completedGoal.premadeGoalId == null) return;
    if (parentGoal.premadeGoalId == null) return;

    final premadeParentResult = await _premadeGoalRepository.getHydratedById(
      parentGoal.premadeGoalId!,
    );
    if (premadeParentResult is Failure) {
      LoggerService.logError(
        'Failed to look up premade parent: ${parentGoal.premadeGoalId}',
      );
      return;
    }

    final premadeParent = premadeParentResult.getValue();
    if (premadeParent == null) return;

    final nextPremade = _findNextPremadeSibling(
      completedPremadeGoalId: completedGoal.premadeGoalId!,
      premadeParent: premadeParent,
    );
    if (nextPremade == null) return;

    // skip if already created
    final hydratedParent = (await _goalRepository.getHydratedById(
      parentGoal.id,
    )).getValue();
    if (hydratedParent == null) return;

    final alreadyExists = hydratedParent.subGoals.any(
      (g) => g.premadeGoalId == nextPremade.id,
    );
    if (alreadyExists) return;

    final unlockInfo = await _earlySubGoalUnlockService.getUnlockInfo(
      parentGoal: hydratedParent,
      premadeSubGoal: nextPremade,
    );

    if (unlockInfo == null) {
      // no planned start resolvable, fall back to creating
      await _doCreate(hydratedParent, nextPremade);
      return;
    }

    if (!unlockInfo.isEarlyUnlock) {
      await _doCreate(hydratedParent, nextPremade);
    }
    // early unlock stays as a placeholder with the unlock button
  }

  PremadeGoal? _findNextPremadeSibling({
    required String completedPremadeGoalId,
    required PremadeGoal premadeParent,
  }) {
    final sorted = premadeParent.subGoals.toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    final completedIndex = sorted.indexWhere(
      (pg) => pg.id == completedPremadeGoalId,
    );

    if (completedIndex < 0 || completedIndex >= sorted.length - 1) return null;
    return sorted[completedIndex + 1];
  }

  Future<void> _doCreate(Goal parent, PremadeGoal premadeChild) async {
    // null anchor lets the use case auto-resolve it
    final result = await _createNextSubGoalUseCase(
      CreateNextSubGoalDto(
        parentGoal: parent,
        premadeSubGoal: premadeChild,
      ),
    );
    if (result is Failure) {
      LoggerService.logError(
        'Failed to create next sibling: ${premadeChild.id}',
      );
    }
  }

  // compare against template count since not all children are materialized
  Future<Goal?> _findParentToAutoComplete({
    required Goal parentGoal,
  }) async {
    if (parentGoal.premadeGoalId == null) return null;
    if (parentGoal.isCompleted) return null;

    final premadeParent = (await _premadeGoalRepository.getHydratedById(
      parentGoal.premadeGoalId!,
    )).getValue();
    if (premadeParent == null) return null;

    final expectedChildCount = premadeParent.subGoals.length;
    if (expectedChildCount == 0) return null;

    final hydratedParent = (await _goalRepository.getHydratedById(
      parentGoal.id,
    )).getValue();
    if (hydratedParent == null) return null;

    final completedCount = hydratedParent.subGoals
        .where((g) => g.isCompleted)
        .length;

    if (completedCount < expectedChildCount) return null;

    LoggerService.logWarning(
      'Auto-completing parent goal ${hydratedParent.id} - '
      'all $expectedChildCount expected sub-goals completed',
    );

    return hydratedParent;
  }
}
