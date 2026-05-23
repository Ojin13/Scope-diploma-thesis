import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/habits/data/data_source_factories/premade_habit_source_factory.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope_core/layers/data/local/daos/habits/premade_habits_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: PremadeHabitRepository)
class PremadeHabitRepositoryImpl
    extends MultiSourceRepository<PremadeHabit, PremadeHabitsTableData>
    implements PremadeHabitRepository {
  PremadeHabitRepositoryImpl(
    PremadeHabitsDao premadeHabitDao,
    this.habitUnitRepo,
    this.habitIntervalRepo,
    this.userRepository,
  ) : super(
        localDbDataSource: PremadeHabitSourceFactory.createSource(
          premadeHabitDao,
        ),
      );
  final HabitUnitRepository habitUnitRepo;
  final HabitIntervalRepository habitIntervalRepo;
  final UserRepository userRepository;

  @override
  Result<Stream<List<PremadeHabit>>> getHydratedStream() {
    try {
      final originalHabitStream = getStream().getValue();
      final intervalStream = habitIntervalRepo.getStream().getValue();
      final unitStream = habitUnitRepo.getStream().getValue();
      final userCacheStream = userRepository.userCache;

      if ([
        originalHabitStream,
        intervalStream,
        unitStream,
      ].any((stream) => stream == null)) {
        return const Failure(
          'Failed to fetch all necessary streams for premade habit hydration',
        );
      }

      final hydratedPremadeHabitStream =
          CombineLatestStream.combine4<
            List<PremadeHabit>,
            List<HabitUnit>,
            List<HabitInterval>,
            Map<String, AppUser>,
            List<PremadeHabit>
          >(
            originalHabitStream!,
            unitStream!,
            intervalStream!,
            userCacheStream,
            (habits, habitUnits, habitIntervals, userCache) {
              // Create lookup maps for efficient habit hydration
              final unitMap = <String, HabitUnit>{};
              for (final unit in habitUnits) {
                unitMap[unit.id] = unit;
              }

              return habits.map((premadeHabit) {
                var hydratedHabit = premadeHabit;

                // Hydrate habit unit
                final habitUnit = unitMap[premadeHabit.habitUnit.id];
                if (habitUnit != null) {
                  hydratedHabit = hydratedHabit.copyWith(habitUnit: habitUnit);
                }

                // Hydrate author user
                if (premadeHabit.author != null) {
                  final author = userCache[premadeHabit.author!.id];

                  if (author != null) {
                    // Only update if we have the full author data
                    hydratedHabit = hydratedHabit.copyWith(author: author);
                  } else if (!userRepository.isFetchingUser(
                    premadeHabit.author!.id,
                  )) {
                    // Trigger fetch for author user (fire and forget)
                    userRepository.fetchUserById(premadeHabit.author!.id);
                  }
                }

                // Hydrate habit intervals (premade intervals are not tied to a specific habit via
                // habitId, so we need to match it directly by interval id)
                final intervalIdToMatch = premadeHabit.habitIntervals.isEmpty
                    ? ''
                    : premadeHabit.habitIntervals.first.id;

                final premadeInterval = habitIntervals
                    .where(
                      // Premade habits always have only one interval
                      (interval) => interval.id == intervalIdToMatch,
                    )
                    .toList();

                // If no match found in stream, keep the original interval (might be from cache or not yet in DB)
                // This can happen for custom premade habits whose intervals haven't been saved to DB yet
                final finalIntervals = premadeInterval.isNotEmpty
                    ? premadeInterval
                    : premadeHabit.habitIntervals;

                return hydratedHabit.copyWith(
                  habitIntervals: finalIntervals,
                );
              }).toList();
            },
          );

      return Success(hydratedPremadeHabitStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch hydrated stream of premade habits';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<PremadeHabit>> changeUsageCount(
    String habitId,
    int increment,
  ) async {
    try {
      final habitResult = await getById(habitId);

      switch (habitResult) {
        case Success(:final value):
          final habit = value;

          final newCount = (habit.numberOfUsers + increment)
              .clamp(0, double.infinity)
              .toInt();

          final updatedHabit = habit.copyWith(numberOfUsers: newCount);
          return await update(updatedHabit);

        case Failure():
          return const Failure('Premade habit not found');
      }
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to change usage count for habit $habitId';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }
}
