import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope/features/habits/domain/models/events/premade_habit_change_event_payload.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/domain/usecases/crud/check_habit_slot_limit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class CreateHabitUseCase implements UseCase<String, HabitCreationDto> {
  CreateHabitUseCase(
    this.habitRepository,
    this.habitUnitRepository,
    this.habitIntervalRepository,
    this.userEventRepository,
    this.premadeHabitRepository,
    this.soldierRepository,
    this._goalHabitConnectorRepository,
    this._unitOfWork,
    this._analyticsService,
    this._completeChecklistItemUseCase,
    this._reconcileHabitNotificationsUseCase,
    this._checkHabitSlotLimitUseCase,
  );
  HabitRepository habitRepository;
  HabitUnitRepository habitUnitRepository;
  HabitIntervalRepository habitIntervalRepository;
  UserEventRepository userEventRepository;
  PremadeHabitRepository premadeHabitRepository;
  SoldierRepository soldierRepository;
  final GoalHabitConnectorRepository _goalHabitConnectorRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;
  final ReconcileHabitNotificationsUseCase _reconcileHabitNotificationsUseCase;
  final CheckHabitSlotLimitUseCase _checkHabitSlotLimitUseCase;

  @override
  Future<Result<String>> call(HabitCreationDto dto) async {
    LoggerService.logDebug(
      'CreateHabitUseCase: creating habit category=${dto.category.name} '
      'isBadHabit=${dto.isBadHabit} fromPremade=${dto.premadeHabitId != null} '
      'linkedToGoal=${dto.linkToGoalId != null} '
      'goalInterval=${dto.goalIntervalType.name} '
      'showInterval=${dto.showHabitIntervalType.name} '
      'hasReminder=${dto.reminderMinuteOfDay != null}',
    );
    try {
      final slotCheck = await _checkHabitSlotLimitUseCase(NoParams());
      switch (slotCheck) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          if (!value) {
            return const Failure('Habit slot limit reached');
          }
      }

      final result = await _unitOfWork.transaction(() async {
        final habitId = createUuid();

        // Unit creation
        final unit = await _handleUnitCreation(dto.habitUnitChoice);
        final goalUnit = await _handleUnitCreation(dto.goalUnitChoice);

        // Interval creation
        final intervals = await _handleIntervalCreation(
          dto,
          habitId,
          unit,
          goalUnit,
        );

        final newHabit = Habit(
          id: habitId,
          name: dto.name,
          description: dto.description,
          isBadHabit: dto.isBadHabit,
          premadeHabitId: dto.premadeHabitId,
          isPublished: false,
          habitUnit: unit,
          habitIntervals: intervals,
          completionLogs: [],
          createdAt: MockableDate.localNow(),
          habitIcon: HabitIconService.getIconByCode(dto.iconCode),
          startDate: dto.startDate,
          endDate: dto.endDate,
          categoryType: dto.category,
          isDeleted: false,
          statStrength: dto.statStrength,
          statIntelligence: dto.statIntelligence,
          statSocial: dto.statSocial,
          statVitality: dto.statVitality,
          statClarity: dto.statClarity,
          statCharisma: dto.statCharisma,
          statWillpower: dto.statWillpower,
          reminderMinuteOfDay: dto.reminderMinuteOfDay,
        );

        final result = await habitRepository.create(newHabit);

        if (result is Failure) {
          // Trigger a rollback by throwing an exception
          throw Exception('Failed to create habit');
        }

        // Create soldier for this habit
        final soldierClass = dto.category.soldierClass;
        final initialStats = SoldierStatsService.getInitialStats(soldierClass);

        final newSoldier = Soldier(
          id: createUuid(),
          habitId: habitId,
          name: dto.name,
          soldierClass: soldierClass,
          armor: initialStats.armor,
          strength: initialStats.strength,
          intelligence: initialStats.intelligence,
          speed: initialStats.speed,
          luck: initialStats.luck,
          vitality: initialStats.vitality,
          isDeleted: false,
        );

        final soldierResult = await soldierRepository.create(newSoldier);

        if (soldierResult is Failure) {
          throw Exception('Failed to create soldier');
        }

        // Create user event if this habit is based on a premade habit
        if (dto.premadeHabitId != null) {
          final payload = PremadeHabitChangeEventPayload(
            habitId: dto.premadeHabitId!,
            isAdded: true,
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
          // Locally increment the usage count of the premade habit
          // so it displays the correct usage even before sync
          await premadeHabitRepository.changeUsageCount(dto.premadeHabitId!, 1);

          // Log analytics event for premade habit adoption
          unawaited(
            _analyticsService.logEvent(
              AnalyticsEvent.premadeHabitAdopted(
                premadeId: dto.premadeHabitId!,
              ),
            ),
          );
        }

        // Link habit to goal if requested
        if (dto.linkToGoalId != null) {
          final connectionResult = await _goalHabitConnectorRepository
              .addConnection(
                dto.linkToGoalId!,
                habitId,
              );
          if (connectionResult is Failure) {
            throw Exception('Failed to connect habit to goal');
          }
        }

        // Log analytics event for habit creation
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.habitCreated(
              hasPremade: dto.premadeHabitId != null,
              category: dto.category,
              isBadHabit: dto.isBadHabit,
              goalIntervalType: dto.goalIntervalType,
            ),
          ),
        );

        return Success(habitId);
      });

      // Fire-and-forget checklist completion (outside transaction)
      if (dto.premadeHabitId != null) {
        unawaited(
          _completeChecklistItemUseCase(ChecklistItemType.getPremadeHabit),
        );
      } else if (!dto.isBadHabit) {
        unawaited(
          _completeChecklistItemUseCase(ChecklistItemType.createCustomHabit),
        );
      }

      // Reconcile per-habit notifications (handles all scheduling logic)
      unawaited(_reconcileHabitNotificationsUseCase());

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create habit';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  Future<HabitUnit> _handleUnitCreation(HabitUnitChoice unitChoice) async {
    switch (unitChoice) {
      case ExistingHabitUnit(:final unit):
        return unit;
      case CustomHabitUnit(:final String name):
        final newUnit = await habitUnitRepository.create(
          HabitUnit(
            id: createUuid(),
            name: name,
            unitType: UnitType.custom,
            isDeleted: false,
          ),
        );

        switch (newUnit) {
          case Success(:final value):
            return value;
          case Failure():
            // Trigger a rollback by throwing an exception
            throw Exception('Failed to create habit unit');
        }
    }
  }

  Future<List<HabitInterval>> _handleIntervalCreation(
    HabitCreationDto dto,
    String habitId,
    HabitUnit unit,
    HabitUnit goalUnit,
  ) async {
    final startDate = dto.startDate.getStartOfGoalInterval(
      dto.goalIntervalType,
    );

    final intervalResult = await habitIntervalRepository.create(
      HabitInterval(
        id: createUuid(),
        habitId: habitId,
        goalIntervalType: dto.goalIntervalType,
        showHabitIntervalType: dto.showHabitIntervalType,
        showHabitOnDays: dto.showHabitOnDays,
        habitUnitId: unit.id,
        completionGoal: dto.completionGoal,
        goalUnitId: goalUnit.id,
        startDate: startDate,
        createdAt: MockableDate.localNow(),
        isDeleted: false,
      ),
    );

    switch (intervalResult) {
      case Success(:final value):
        return [value];
      case Failure():
        // Trigger a rollback by throwing an exception
        throw Exception('Failed to create habit interval');
    }
  }
}
