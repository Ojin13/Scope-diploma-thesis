import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/goals/domain/models/events/premade_goal_change_event_payload.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart';
import 'package:scope/features/goals/domain/services/premade_task_creator_service.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_next_sub_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/clone_premade_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_next_sub_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class ClonePremadeGoalUseCase implements UseCase<String, ClonePremadeGoalDto> {
  ClonePremadeGoalUseCase(
    this._goalRepository,
    this._premadeGoalRepository,
    this._timePeriodRepository,
    this._unitOfWork,
    this._analyticsService,
    this._premadeTaskCreatorService,
    this._completeChecklistItemUseCase,
    this._createNextSubGoalUseCase,
    this._reconcileRetrospectionNotifications,
    this._userEventRepository,
  );

  final GoalRepository _goalRepository;
  final PremadeGoalRepository _premadeGoalRepository;
  final TimePeriodRepository _timePeriodRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final PremadeTaskCreatorService _premadeTaskCreatorService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;
  final CreateNextSubGoalUseCase _createNextSubGoalUseCase;
  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;
  final UserEventRepository _userEventRepository;

  @override
  Future<Result<String>> call(ClonePremadeGoalDto dto) async {
    LoggerService.logDebug(
      'ClonePremadeGoalUseCase: cloning premadeGoal=${dto.premadeGoal.id} '
      'periodType=${dto.premadeGoal.timePeriodType.name} '
      'weeklyRetrospection=${dto.weeklyRetrospectionEnabled} '
      'monthlyRetrospection=${dto.monthlyRetrospectionEnabled} '
      'hasStartDate=${dto.startDate != null}',
    );
    try {
      final result = await _unitOfWork.transaction(() async {
        final premadeGoal = dto.premadeGoal;

        final anchor = dto.startDate ?? MockableDate.localNow();

        // normalize to the period start to match the task list key format
        final normalizedDate = anchor.getStartOfTimePeriod(
          premadeGoal.timePeriodType,
        );
        final timePeriodResult = await _timePeriodRepository
            .handleTimePeriodInitialization(
              timePeriodType: premadeGoal.timePeriodType,
              timePeriodValue: normalizedDate,
            );
        if (timePeriodResult is Failure) {
          throw Exception('Failed to initialize time period');
        }
        final timePeriod = timePeriodResult.getValue()!;

        final deadline = _computeInitialDeadline(anchor, premadeGoal);

        final rootGoalId = createUuid();
        final rootGoal = Goal(
          id: rootGoalId,
          name: premadeGoal.name,
          description: premadeGoal.description,
          timePeriod: timePeriod,
          categoryType: premadeGoal.categoryType,
          isCompleted: false,
          isDeleted: false,
          started: anchor,
          deadline: deadline,
          allowUnorderedCompletion: premadeGoal.allowUnorderedCompletion,
          isContainer: premadeGoal.isContainer,
          imagePath: premadeGoal.imagePath,
          premadeGoalId: premadeGoal.id,
          premadeDungeonId: premadeGoal.premadeDungeonId,
          weeklyRetrospectionEnabled: dto.weeklyRetrospectionEnabled,
          monthlyRetrospectionEnabled: dto.monthlyRetrospectionEnabled,
          reflectionReminderMinuteOfDay: dto.reflectionReminderMinuteOfDay,
          createdAt: MockableDate.localNow(),
        );

        final createResult = await _goalRepository.create(rootGoal);
        if (createResult is Failure) {
          throw Exception('Failed to create goal: ${premadeGoal.name}');
        }

        await _premadeTaskCreatorService.createTasksForGoal(
          premadeTasks: premadeGoal.connectedTasks,
          goalId: rootGoalId,
          parentTimePeriod: timePeriod,
        );

        await _premadeTaskCreatorService.createInfocardsForGoal(
          premadeInfocards: premadeGoal.connectedInfocards,
          goalId: rootGoalId,
          parentTimePeriod: timePeriod,
        );

        if (premadeGoal.subGoals.isNotEmpty) {
          if (premadeGoal.allowUnorderedCompletion) {
            // unordered, create all with offset-adjusted anchors
            for (final premadeChild in premadeGoal.subGoals) {
              final childAnchor = anchor.advanceBy(
                premadeChild.timePeriodType,
                premadeChild.timePeriodOffset,
              );
              await _createNextSubGoalUseCase(
                CreateNextSubGoalDto(
                  parentGoal: rootGoal,
                  premadeSubGoal: premadeChild,
                  anchor: childAnchor,
                ),
              );
            }
          } else {
            await _createNextSubGoalUseCase(
              CreateNextSubGoalDto(
                parentGoal: rootGoal,
                premadeSubGoal: premadeGoal.subGoals.first,
                anchor: anchor,
              ),
            );
          }
        }

        await _premadeGoalRepository.changeUsageCount(premadeGoal.id, 1);
        final payload = PremadeGoalChangeEventPayload(
          goalId: premadeGoal.id,
          isAdded: true,
        );
        await _userEventRepository.create(
          UserEvent(
            id: createUuid(),
            eventType: UserEventType.premadeGoalChange,
            eventData: jsonEncode(payload.toJson()),
            isDeleted: false,
          ),
        );

        // fires once for the root, the cascade stays silent by design
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.premadeGoalStarted(
              premadeGoalId: premadeGoal.id,
              category: premadeGoal.categoryType,
              timePeriodType: premadeGoal.timePeriodType,
            ),
          ),
        );

        return Success(rootGoalId);
      });

      unawaited(
        _completeChecklistItemUseCase(
          ChecklistItemType.startFirstPremadeGoal,
        ),
      );

      unawaited(_reconcileRetrospectionNotifications());

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to clone premade goal';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  DateTime _computeInitialDeadline(DateTime anchor, PremadeGoal premadeGoal) {
    if (premadeGoal.isContainer && premadeGoal.subGoals.isNotEmpty) {
      final childPeriodType = premadeGoal.subGoals.first.timePeriodType;
      final periodCount = premadeGoal.subGoals.length;
      final lastPeriodStart = anchor.advanceBy(
        childPeriodType,
        periodCount - 1,
      );
      return lastPeriodStart.getEndOfTimePeriod(childPeriodType);
    }
    return anchor.getEndOfTimePeriod(premadeGoal.timePeriodType);
  }
}
