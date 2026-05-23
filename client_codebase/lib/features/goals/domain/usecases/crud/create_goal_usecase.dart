import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/services/goal_period_validation_service.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_creation_dto.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class CreateGoalUsecase implements UseCase<void, GoalCreationDto> {
  CreateGoalUsecase(
    this._goalRepository,
    this._unitOfWork,
    this._analyticsService,
    this._completeChecklistItemUseCase,
    this._goalPeriodValidationService,
  );
  final GoalRepository _goalRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;
  final GoalPeriodValidationService _goalPeriodValidationService;

  @override
  Future<Result<void>> call(GoalCreationDto dto) async {
    LoggerService.logDebug(
      'CreateGoalUsecase: creating goal parentGoalId=${dto.parentGoalId} '
      'periodType=${dto.timePeriod.timePeriodType.name} '
      'category=${dto.category?.name} '
      'isRootParent=${dto.isRootParent} '
      'allowUnordered=${dto.allowUnorderedCompletion}',
    );
    try {
      final result = await _unitOfWork.transaction(() async {
        final goalId = createUuid();

        Goal? parentGoal;
        Goal? hydratedParentGoal;
        if (dto.parentGoalId != null) {
          parentGoal = Goal.empty(dto.parentGoalId!);

          final parentResult = await _goalRepository.getById(dto.parentGoalId!);
          if (parentResult is Success<Goal>) {
            hydratedParentGoal = parentResult.value;

            final canNest = _goalPeriodValidationService.canNestSubGoal(
              dto.timePeriod.timePeriodType,
              hydratedParentGoal.timePeriod.timePeriodType,
            );
            if (!canNest) {
              throw Exception(
                'Sub-goal period type '
                '${dto.timePeriod.timePeriodType.name} cannot be nested '
                'under parent with period type '
                '${hydratedParentGoal.timePeriod.timePeriodType.name}',
              );
            }
          }
        }

        // sub-goal deadlines are clamped to the parent
        var deadline = dto.deadline;

        if (deadline != null && hydratedParentGoal != null) {
          deadline = deadline.clampBefore(
            hydratedParentGoal.effectiveDeadline,
          );
        }

        final newGoal = Goal(
          id: goalId,
          name: dto.name,
          description: dto.description,
          timePeriod: dto.timePeriod,
          categoryType: dto.category,
          isCompleted: false,
          isDeleted: false,
          started: dto.started,
          deadline: deadline,
          allowUnorderedCompletion: dto.allowUnorderedCompletion,
          isRootParent: dto.isRootParent,
          motivation: dto.motivation,
          desiredOutcome: dto.desiredOutcome,
          weeklyRetrospectionEnabled: dto.weeklyRetrospectionEnabled,
          monthlyRetrospectionEnabled: dto.monthlyRetrospectionEnabled,
          reflectionReminderMinuteOfDay: dto.reflectionReminderMinuteOfDay,
          premadeGoalId: dto.premadeGoalId,
          parentGoal: parentGoal,
          createdAt: MockableDate.localNow(),
        );

        final result = await _goalRepository.create(newGoal);

        if (result is Failure) {
          throw Exception('Failed to create goal');
        }

        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.goalCreated(
              category: dto.category,
              timePeriodType: dto.timePeriod.timePeriodType,
            ),
          ),
        );

        return result;
      });

      if (result is Success) {
        unawaited(
          _completeChecklistItemUseCase(
            ChecklistItemType.createFirstCustomGoal,
          ),
        );
      }

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create goal';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
