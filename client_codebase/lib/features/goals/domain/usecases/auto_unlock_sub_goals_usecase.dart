import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_search.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_next_sub_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_next_sub_goal_dto.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// day-level children unlock by date alone, no prior-sibling requirement
@injectable
class AutoUnlockSubGoalsUsecase implements UseCase<void, NoParams> {
  AutoUnlockSubGoalsUsecase(
    this._goalRepository,
    this._premadeGoalRepository,
    this._createNextSubGoalUseCase,
    this._earlySubGoalUnlockService,
  );

  final GoalRepository _goalRepository;
  final PremadeGoalRepository _premadeGoalRepository;
  final CreateNextSubGoalUseCase _createNextSubGoalUseCase;
  final EarlySubGoalUnlockService _earlySubGoalUnlockService;

  @override
  Future<Result<void>> call(NoParams params) async {
    LoggerService.logDebug(
      'AutoUnlockSubGoalsUsecase: running auto-unlock pass',
    );
    try {
      final streamResult = _goalRepository.getHydratedStream();
      if (streamResult is Failure) {
        return const Failure('Failed to get goals stream');
      }

      final allGoals = await streamResult.getValue()!.first;
      // the stream returns every goal flat, so filter to roots or we'd
      // visit each one twice during recursion
      final goals = allGoals.where((g) => g.parentGoal == null).toList();

      final premadeStreamResult = _premadeGoalRepository.getHydratedStream();
      if (premadeStreamResult is Failure) {
        return const Failure('Failed to get premade goals stream');
      }
      final allPremadeGoals = await premadeStreamResult.getValue()!.first;

      final candidateParents = _findCandidateParents(goals, allPremadeGoals);

      var unlockCount = 0;

      for (final candidate in candidateParents) {
        final unlocked = await _processParentGoal(
          candidate.parent,
          candidate.premadeParent,
        );
        unlockCount += unlocked;
      }

      if (unlockCount > 0) {
        LoggerService.logWarning(
          'Auto-unlocked $unlockCount sub-goal(s) on startup/day change',
        );
      }

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to auto-unlock sub-goals';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  List<_CandidateParent> _findCandidateParents(
    List<Goal> goals,
    List<PremadeGoal> allPremadeGoals,
  ) {
    final candidates = <_CandidateParent>[];
    _collectCandidatesRecursively(goals, allPremadeGoals, candidates);
    return candidates;
  }

  void _collectCandidatesRecursively(
    List<Goal> goals,
    List<PremadeGoal> allPremadeGoals,
    List<_CandidateParent> candidates,
  ) {
    for (final goal in goals) {
      if (goal.premadeGoalId != null &&
          !goal.allowUnorderedCompletion &&
          !goal.isCompleted &&
          !goal.isDeleted) {
        final premadeGoal = allPremadeGoals.findById(goal.premadeGoalId!);
        if (premadeGoal != null && premadeGoal.subGoals.isNotEmpty) {
          candidates.add(_CandidateParent(goal, premadeGoal));
        }
      }

      _collectCandidatesRecursively(goal.subGoals, allPremadeGoals, candidates);
    }
  }

  Future<int> _processParentGoal(
    Goal parent,
    PremadeGoal premadeParent,
  ) async {
    var unlockCount = 0;
    final createdChildIds = parent.subGoals
        .map((g) => g.premadeGoalId)
        .whereType<String>()
        .toSet();

    for (final premadeChild in premadeParent.subGoals) {
      if (createdChildIds.contains(premadeChild.id)) continue;

      // day levels unlock on date alone
      final isDayLevel = premadeChild.timePeriodType == TimePeriodType.day;
      if (!isDayLevel) {
        final previousCreated = _findPreviousCreatedSibling(
          premadeChild,
          premadeParent,
          parent,
        );
        if (previousCreated == null && premadeChild.sortOrder > 0) break;
        if (previousCreated != null && !previousCreated.isCompleted) break;
      }

      final unlockInfo = await _earlySubGoalUnlockService.getUnlockInfo(
        parentGoal: parent,
        premadeSubGoal: premadeChild,
      );

      if (unlockInfo == null) continue;

      if (unlockInfo.isEarlyUnlock) {
        // keep scanning day children, stop on coarser levels
        if (isDayLevel) {
          continue;
        }
        break;
      }

      final result = await _createNextSubGoalUseCase(
        CreateNextSubGoalDto(
          parentGoal: parent,
          premadeSubGoal: premadeChild,
        ),
      );

      if (result is Success) {
        unlockCount++;
      } else {
        LoggerService.logError(
          'Failed to auto-unlock sub-goal ${premadeChild.id}',
        );
      }
    }

    return unlockCount;
  }

  Goal? _findPreviousCreatedSibling(
    PremadeGoal premadeChild,
    PremadeGoal premadeParent,
    Goal parent,
  ) {
    final previousPremade =
        premadeParent.subGoals
            .where((pg) => pg.sortOrder < premadeChild.sortOrder)
            .toList()
          ..sort((a, b) => b.sortOrder.compareTo(a.sortOrder));

    if (previousPremade.isEmpty) return null;

    final previousPremadeId = previousPremade.first.id;
    return parent.subGoals
        .where((g) => g.premadeGoalId == previousPremadeId)
        .firstOrNull;
  }
}

class _CandidateParent {
  const _CandidateParent(this.parent, this.premadeParent);
  final Goal parent;
  final PremadeGoal premadeParent;
}
