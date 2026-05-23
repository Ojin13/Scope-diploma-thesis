import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope/features/habits/domain/models/events/premade_habit_change_event_payload.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class DeleteHabitUseCase implements UseCase<void, Habit> {
  DeleteHabitUseCase({
    required this.habitRepository,
    required this.habitIntervalRepository,
    required this.habitCompletionLogRepository,
    required this.userEventRepository,
    required this.premadeHabitRepository,
    required this.habitUnitRepository,
    required this.goalHabitConnectorRepository,
    required this.soldierRepository,
    required UnitOfWork unitOfWork,
    required AnalyticsService analyticsService,
    required ReconcileHabitNotificationsUseCase
    reconcileHabitNotificationsUseCase,
  }) : _unitOfWork = unitOfWork,
       _analyticsService = analyticsService,
       _reconcileHabitNotificationsUseCase = reconcileHabitNotificationsUseCase;
  HabitRepository habitRepository;
  HabitIntervalRepository habitIntervalRepository;
  HabitCompletionLogRepository habitCompletionLogRepository;
  UserEventRepository userEventRepository;
  PremadeHabitRepository premadeHabitRepository;
  HabitUnitRepository habitUnitRepository;
  GoalHabitConnectorRepository goalHabitConnectorRepository;
  SoldierRepository soldierRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final ReconcileHabitNotificationsUseCase _reconcileHabitNotificationsUseCase;

  @override
  Future<Result<void>> call(Habit habit) async {
    LoggerService.logDebug(
      'DeleteHabitUseCase: deleting habit=${habit.id} '
      'isBadHabit=${habit.isBadHabit} category=${habit.categoryType.name} '
      'hasPremade=${habit.premadeHabitId != null}',
    );
    try {
      final result = await _unitOfWork.transaction(() async {
        // 1.) Delete habit completion logs
        final logDeletionResult = await habitCompletionLogRepository
            .deleteHabitCompletionLogs(habit.id);
        if (logDeletionResult is Failure) {
          throw Exception('Failed to delete habit completion logs');
        }

        // 2.) Delete habit intervals
        final intervalDeletionResult = await habitIntervalRepository
            .deleteHabitIntervals(habit.id);
        if (intervalDeletionResult is Failure) {
          throw Exception('Failed to delete habit intervals');
        }

        // 3.) Delete goal-habit connectors referencing this habit
        final connectorDeletionResult = await goalHabitConnectorRepository
            .removeAllByHabitId(habit.id);
        if (connectorDeletionResult is Failure) {
          throw Exception('Failed to delete goal-habit connectors');
        }

        // 4.) Delete soldiers associated with this habit
        final soldierDeletionResult = await soldierRepository.deleteByHabitId(
          habit.id,
        );
        if (soldierDeletionResult is Failure) {
          throw Exception('Failed to delete soldiers');
        }

        // 5.) Delete the habit itself
        final habitDeletionResult = await habitRepository.delete(habit.id);
        if (habitDeletionResult is Failure) {
          throw Exception('Failed to delete habit');
        }

        // 6.) Create user event if this habit was based on a premade habit
        if (habit.premadeHabitId != null) {
          final payload = PremadeHabitChangeEventPayload(
            habitId: habit.premadeHabitId!,
            isAdded: false,
          );
          await userEventRepository.create(
            UserEvent(
              id: createUuid(),
              eventType: UserEventType.premadeHabitChange,
              eventData: jsonEncode(payload.toJson()),
              isDeleted: false,
            ),
          );

          // Optimistic local update:
          // Locally decrement the usage count of the premade habit
          // so it displays the correct usage even before sync
          await premadeHabitRepository.changeUsageCount(
            habit.premadeHabitId!,
            -1,
          );
        }

        // 7.) Clean up custom premade habit related entities if this habit
        // was created from a custom premade habit (user-published, not default)
        // A custom premade habit has an author (author != null)
        if (habit.premadeHabitId != null) {
          final premadeHabitId = habit.premadeHabitId!;
          final premadeHabitResult = await premadeHabitRepository.getById(
            premadeHabitId,
          );

          if (premadeHabitResult is Success<PremadeHabit>) {
            final premadeHabit = premadeHabitResult.value;

            // Only clean up if this is a CUSTOM premade habit (has an author)
            if (premadeHabit.author != null) {
              // 5a.) Delete the cloned custom unit used by this habit
              // (linked to the premade habit but owned by the user, isTemplate=false)
              final unit = habit.habitUnit;
              if (!unit.isGlobal &&
                  !unit.isTemplate &&
                  unit.isClonedFromPremade &&
                  unit.unitType == UnitType.custom) {
                await habitUnitRepository.delete(unit.id);
              }

              // 5b.) Delete template intervals
              for (final interval in premadeHabit.habitIntervals) {
                if (interval.isTemplate) {
                  await habitIntervalRepository.delete(interval.id);
                }
              }

              // 5c.) Delete template unit only if it's NOT global
              final templateUnit = premadeHabit.habitUnit;
              if (templateUnit.isTemplate &&
                  !templateUnit.isGlobal &&
                  templateUnit.unitType == UnitType.custom) {
                await habitUnitRepository.delete(templateUnit.id);
              }

              // 5d.) Delete the premade habit local copy
              await premadeHabitRepository.delete(premadeHabitId);
            }
          }
        }

        // Log analytics event
        unawaited(
          _analyticsService.logEvent(
            const AnalyticsEvent.habitDeleted(),
          ),
        );

        return habitDeletionResult;
      });

      // Reconcile per-habit notifications (deleted habit won't appear in snapshot)
      unawaited(_reconcileHabitNotificationsUseCase());

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete habit';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
