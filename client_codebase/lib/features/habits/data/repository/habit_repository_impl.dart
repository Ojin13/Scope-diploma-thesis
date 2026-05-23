import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_source_factory.dart';
import 'package:scope/features/habits/data/mappers/habit_mapper.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/services/habit_hp_calculation_service.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: HabitRepository)
class HabitRepositoryImpl extends MultiSourceRepository<Habit, HabitsTableData>
    implements HabitRepository {
  HabitRepositoryImpl(
    HabitDao habitDao,
    EncryptionService encryptionService,
    this.habitUnitRepo,
    this.habitIntervalRepo,
    this.habitCompletionsRepo,
    this.soldierRepo,
    this.dayChangeService,
  ) : _habitDao = habitDao,
      _encryptionService = encryptionService,
      super(localDbDataSource: HabitSourceFactory.createSource(habitDao));
  final HabitDao _habitDao;
  final EncryptionService _encryptionService;
  final HabitUnitRepository habitUnitRepo;
  final HabitIntervalRepository habitIntervalRepo;
  final HabitCompletionLogRepository habitCompletionsRepo;
  final SoldierRepository soldierRepo;
  final DayChangeService dayChangeService;

  @override
  Result<Stream<List<Habit>>> getHydratedStream() {
    try {
      final originalHabitStream = getStream().getValue();
      final intervalStream = habitIntervalRepo.getStream().getValue();
      final unitStream = habitUnitRepo.getStream().getValue();
      final completionStream = habitCompletionsRepo.getStream().getValue();
      final soldierStream = soldierRepo.getStream().getValue();
      final dayChangeStream = dayChangeService.dayChangeStream;

      if ([
        originalHabitStream,
        intervalStream,
        unitStream,
        completionStream,
        soldierStream,
      ].any((stream) => stream == null)) {
        return const Failure(
          'Failed to fetch all necessary streams for habit hydration',
        );
      }

      final hydratedHabitStream =
          CombineLatestStream.combine6<
            List<Habit>,
            List<HabitUnit>,
            List<HabitInterval>,
            List<HabitCompletionLog>,
            List<Soldier>,
            DateTime,
            List<Habit>
          >(
            originalHabitStream!,
            unitStream!,
            intervalStream!,
            completionStream!,
            soldierStream!,
            dayChangeStream,
            (
              habits,
              habitUnits,
              habitIntervals,
              completionLogs,
              soldiers,
              _,
            ) {
              // Create lookup maps for efficient habit hydration
              final unitMap = <String, HabitUnit>{};
              for (final unit in habitUnits) {
                unitMap[unit.id] = unit;
              }

              // Map soldiers by habitId for quick lookup
              final soldierByHabitId = <String, Soldier>{};
              for (final soldier in soldiers) {
                if (!soldier.isDeleted) {
                  soldierByHabitId[soldier.habitId] = soldier;
                }
              }

              final intervalsByHabitId = <String, List<HabitInterval>>{};
              for (final interval in habitIntervals) {
                // Skip template/global intervals (those with null habitId)
                if (interval.habitId != null) {
                  intervalsByHabitId
                      .putIfAbsent(interval.habitId!, () => [])
                      .add(interval);
                }
              }

              final completionsByHabitId = <String, List<HabitCompletionLog>>{};
              for (final completion in completionLogs) {
                completionsByHabitId
                    .putIfAbsent(completion.habitId, () => [])
                    .add(completion);
              }

              return habits.map((habit) {
                var hydratedHabit = habit;

                // Hydrate habit unit
                final habitUnit = unitMap[habit.habitUnit.id];
                if (habitUnit != null) {
                  hydratedHabit = hydratedHabit.copyWith(habitUnit: habitUnit);
                }

                // Hydrate habit intervals
                final intervals = intervalsByHabitId[habit.id] ?? [];
                hydratedHabit = hydratedHabit.copyWith(
                  habitIntervals: intervals,
                );

                // Hydrate completion logs
                final completions = completionsByHabitId[habit.id] ?? [];
                hydratedHabit = hydratedHabit.copyWith(
                  completionLogs: completions,
                );

                // Calculate and hydrate HP percentage
                final hpPercentage = HabitHpCalculationService.calculateHabitHp(
                  habit: hydratedHabit,
                  completionLogs: completions,
                );
                hydratedHabit = hydratedHabit.copyWith(
                  hpPercentage: hpPercentage,
                );

                // Hydrate soldier with computed fields
                final soldier = soldierByHabitId[habit.id];
                if (soldier != null) {
                  final hydratedSoldier = SoldierStatsService.hydrateSoldier(
                    soldier: soldier,
                    level: hydratedHabit.getHabitLevel(),
                    hpPercentage: hpPercentage.toDouble(),
                    demonCategory: hydratedHabit.isBadHabit
                        ? hydratedHabit.categoryType
                        : null,
                  );
                  hydratedHabit = hydratedHabit.copyWith(
                    soldier: hydratedSoldier,
                  );
                }

                return hydratedHabit;
              }).toList();
            },
          );

      return Success(hydratedHabitStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch hydrated stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<Habit?>> getPublishedByPremadeHabitId(
    String premadeHabitId,
  ) async {
    try {
      final entity = await _habitDao.getPublishedByPremadeHabitId(
        premadeHabitId,
      );
      if (entity == null) {
        return const Success(null);
      }
      final habit = await HabitMapper.toDomain(
        entity,
        _encryptionService.decrypt,
      );
      return Success(habit);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get published habit by premade habit ID';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }

  @override
  Future<Result<Habit?>> getByPremadeHabitId(
    String premadeHabitId,
  ) async {
    try {
      final entities = await _habitDao.getByPremadeHabitId(
        premadeHabitId,
      );
      if (entities.isEmpty) {
        return const Success(null);
      }
      final habit = await HabitMapper.toDomain(
        entities.first,
        _encryptionService.decrypt,
      );
      return Success(habit);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get habit by premade habit ID';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }
}
