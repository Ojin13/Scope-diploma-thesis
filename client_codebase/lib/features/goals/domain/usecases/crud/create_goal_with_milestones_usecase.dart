import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_wizard_submission_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class CreateGoalWithMilestonesUsecase
    implements UseCase<String, GoalWizardSubmissionDto> {
  CreateGoalWithMilestonesUsecase(
    this._goalRepository,
    this._timePeriodRepository,
    this._unitOfWork,
    this._analyticsService,
    this._completeChecklistItemUseCase,
    this._reconcileRetrospectionNotifications,
  );

  final GoalRepository _goalRepository;
  final TimePeriodRepository _timePeriodRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;
  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;

  @override
  Future<Result<String>> call(GoalWizardSubmissionDto dto) async {
    LoggerService.logDebug(
      'CreateGoalWithMilestonesUsecase: creating goal '
      'periodType=${dto.periodType.name} '
      'durationCount=${dto.durationCount} '
      'milestones=${dto.milestones.length} '
      'weeklyRetrospection=${dto.weeklyRetrospectionEnabled} '
      'monthlyRetrospection=${dto.monthlyRetrospectionEnabled}',
    );
    try {
      final rootGoalId = await _unitOfWork.transaction(() async {
        final rootTimePeriod = await _initializeTimePeriod(
          periodType: dto.periodType,
          periodStart: dto.startDate,
        );

        final isMultiPeriod = dto.durationCount > 1;
        final goalId = createUuid();

        final rootGoal = Goal(
          id: goalId,
          name: dto.goalName,
          description: dto.goalDescription,
          timePeriod: rootTimePeriod,
          isCompleted: false,
          isDeleted: false,
          started: dto.startDate,
          deadline: dto.deadline,
          allowUnorderedCompletion: true,
          isRootParent: isMultiPeriod,
          isContainer: isMultiPeriod,
          motivation: dto.motivation?.trim().isNotEmpty ?? false
              ? dto.motivation
              : null,
          desiredOutcome: dto.desiredOutcome?.trim().isNotEmpty ?? false
              ? dto.desiredOutcome
              : null,
          weeklyRetrospectionEnabled: dto.weeklyRetrospectionEnabled,
          monthlyRetrospectionEnabled: dto.monthlyRetrospectionEnabled,
          reflectionReminderMinuteOfDay: dto.reflectionReminderMinuteOfDay,
          createdAt: MockableDate.localNow(),
        );

        final createResult = await _goalRepository.create(rootGoal);
        if (createResult is Failure) {
          throw Exception('Failed to create root goal');
        }

        // reflection fields stay on the root, milestones don't carry them
        for (final milestone in dto.milestones) {
          await _createMilestoneGoal(
            milestone: milestone,
            parentGoalId: goalId,
          );
        }

        return goalId;
      });

      // wizard doesn't collect category, so it's always null here
      unawaited(
        _analyticsService.logEvent(
          AnalyticsEvent.goalCreated(
            category: null,
            timePeriodType: dto.periodType,
          ),
        ),
      );
      unawaited(
        _completeChecklistItemUseCase(
          ChecklistItemType.createFirstCustomGoal,
        ),
      );

      unawaited(_reconcileRetrospectionNotifications());

      return Success(rootGoalId);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create goal with milestones';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<String> _createMilestoneGoal({
    required MilestoneSubmissionDto milestone,
    required String parentGoalId,
  }) async {
    final timePeriod = await _initializeTimePeriod(
      periodType: milestone.periodType,
      periodStart: milestone.periodStart,
    );

    final deadline = milestone.periodStart.getEndOfTimePeriod(
      milestone.periodType,
    );

    final milestoneId = createUuid();
    final milestoneGoal = Goal(
      id: milestoneId,
      name: milestone.name,
      description: milestone.description,
      timePeriod: timePeriod,
      isCompleted: false,
      isDeleted: false,
      started: milestone.periodStart,
      deadline: deadline,
      allowUnorderedCompletion: true,
      parentGoal: Goal.empty(parentGoalId),
      sortOrder: milestone.sortOrder,
      createdAt: MockableDate.localNow(),
    );

    final result = await _goalRepository.create(milestoneGoal);
    if (result is Failure) {
      throw Exception('Failed to create milestone: ${milestone.name}');
    }
    return milestoneId;
  }

  Future<TimePeriod> _initializeTimePeriod({
    required TimePeriodType periodType,
    required DateTime periodStart,
  }) async {
    final normalizedStart = periodStart.getStartOfTimePeriod(periodType);
    final result = await _timePeriodRepository.handleTimePeriodInitialization(
      timePeriodType: periodType,
      timePeriodValue: normalizedStart,
    );
    if (result is Failure) {
      throw Exception('Failed to initialize time period');
    }
    return result.getValue()!;
  }
}
