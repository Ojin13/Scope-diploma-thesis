import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/events/premade_goal_change_event_payload.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/infocard_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/delete_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class DeleteGoalUsecase implements UseCase<void, DeleteGoalDto> {
  DeleteGoalUsecase(
    this._goalRepository,
    this._unitOfWork,
    this._analyticsService,
    this._infocardRepository,
    this._goalHabitConnectorRepository,
    this._taskGoalConnectorRepository,
    this._taskRepository,
    this._journalEntryRepository,
    this._reconcileRetrospectionNotifications,
    this._premadeGoalRepository,
    this._userEventRepository,
  );
  final GoalRepository _goalRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final InfocardRepository _infocardRepository;
  final GoalHabitConnectorRepository _goalHabitConnectorRepository;
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;
  final TaskRepository _taskRepository;
  final JournalEntryRepository _journalEntryRepository;
  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;
  final PremadeGoalRepository _premadeGoalRepository;
  final UserEventRepository _userEventRepository;

  @override
  Future<Result<void>> call(DeleteGoalDto dto) async {
    LoggerService.logDebug(
      'DeleteGoalUsecase: deleting goal=${dto.goal.id} '
      'deleteConnectedTasks=${dto.deleteConnectedTasks} '
      'isPremade=${dto.goal.premadeGoalId != null}',
    );
    try {
      final goal = dto.goal;

      final allGoalIds = await _goalRepository.getAllDescendantIds(goal.id);

      final result = await _unitOfWork.transaction(() async {
        final deleteResult = await _goalRepository.deleteWithSubGoals(goal);

        if (deleteResult is Failure) {
          throw Exception('Failed to delete goal');
        }

        final infocardResult = await _infocardRepository.deleteByGoalIds(
          allGoalIds,
        );
        if (infocardResult is Failure) {
          LoggerService.logWarning(
            'Failed to cascade-delete infocards for goal ${goal.id}',
          );
        }

        // habits are kept, only connectors are removed
        final habitConnectorResult = await _goalHabitConnectorRepository
            .removeAllByGoalIds(allGoalIds);
        if (habitConnectorResult is Failure) {
          LoggerService.logWarning(
            'Failed to cascade-delete habit connectors for goal ${goal.id}',
          );
        }

        final taskConnectorResult = await _taskGoalConnectorRepository
            .removeAllByGoalIds(allGoalIds);
        if (taskConnectorResult is Failure) {
          LoggerService.logWarning(
            'Failed to cascade-delete task connectors for goal ${goal.id}',
          );
        }

        // entries are kept, we just null out goalId
        final journalResult = await _journalEntryRepository.clearGoalIdForGoals(
          allGoalIds,
        );
        if (journalResult is Failure) {
          LoggerService.logWarning(
            'Failed to clear goalId on journal entries for goal ${goal.id}',
          );
        }

        // kept tasks get premadeTaskId cleared so they're no longer orphans
        final connectedTaskIds = _collectAllConnectedTaskIds(goal);
        if (dto.deleteConnectedTasks) {
          if (connectedTaskIds.isNotEmpty) {
            // collect descendants before deletion while tasks still exist
            final descendantResult = await _taskRepository.getAllDescendantIds(
              connectedTaskIds,
            );
            final descendantIds = descendantResult is Success<List<String>>
                ? descendantResult.value
                : <String>[];
            final allDeletedTaskIds = [
              ...connectedTaskIds,
              ...descendantIds,
            ];

            // removeAllByGoalIds only cleans the goal side, subtasks need this
            final taskConnectorCleanup = await _taskGoalConnectorRepository
                .removeAllByTaskIds(allDeletedTaskIds);
            if (taskConnectorCleanup is Failure) {
              LoggerService.logWarning(
                'Failed to clean task-goal connectors for deleted tasks '
                'of goal ${goal.id}',
              );
            }

            final taskDeleteResult = await _taskRepository
                .deleteByIdsWithSubtasks(connectedTaskIds);
            if (taskDeleteResult is Failure) {
              LoggerService.logWarning(
                'Failed to cascade-delete tasks for goal ${goal.id}',
              );
            }
          }
        } else if (connectedTaskIds.isNotEmpty) {
          final clearResult = await _taskRepository.clearPremadeTaskIdForTasks(
            connectedTaskIds,
          );
          if (clearResult is Failure) {
            LoggerService.logWarning(
              'Failed to clear premadeTaskId on kept tasks for goal '
              '${goal.id}',
            );
          }
        }

        // only the root carries premadeGoalId, walk up to find it
        final rootPremadeGoalId = goal.rootGoal.premadeGoalId;
        if (rootPremadeGoalId != null) {
          await _premadeGoalRepository.changeUsageCount(
            rootPremadeGoalId,
            -1,
          );
          final payload = PremadeGoalChangeEventPayload(
            goalId: rootPremadeGoalId,
            isAdded: false,
          );
          await _userEventRepository.create(
            UserEvent(
              id: createUuid(),
              eventType: UserEventType.premadeGoalChange,
              eventData: jsonEncode(payload.toJson()),
              isDeleted: false,
            ),
          );
        }

        unawaited(
          _analyticsService.logEvent(
            const AnalyticsEvent.goalDeleted(),
          ),
        );

        return deleteResult;
      });

      unawaited(_reconcileRetrospectionNotifications());

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete goal';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  List<String> _collectAllConnectedTaskIds(Goal goal) {
    final taskIds = <String>[];
    for (final task in goal.connectedTasks) {
      taskIds.add(task.id);
    }
    for (final subGoal in goal.subGoals) {
      taskIds.addAll(_collectAllConnectedTaskIds(subGoal));
    }
    return taskIds;
  }
}
