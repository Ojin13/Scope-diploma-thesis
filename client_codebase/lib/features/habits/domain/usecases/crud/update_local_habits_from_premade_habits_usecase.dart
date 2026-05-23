import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class UpdateLocalHabitsFromPremadeHabitsUseCase
    implements UseCase<void, List<PremadeHabit>> {
  UpdateLocalHabitsFromPremadeHabitsUseCase(this.habitRepository);
  final HabitRepository habitRepository;

  @override
  Future<Result<void>> call(List<PremadeHabit> syncedPremadeHabits) async {
    LoggerService.logDebug(
      'UpdateLocalHabitsFromPremadeHabitsUseCase: syncing '
      'syncedPremadeCount=${syncedPremadeHabits.length}',
    );
    try {
      if (syncedPremadeHabits.isEmpty) {
        // No premade habits synced, nothing to update
        return const Success(null);
      }

      // Get all local habits
      final allHabitsResult = await habitRepository.getSnapshot();
      switch (allHabitsResult) {
        case Failure():
          return allHabitsResult;
        case Success(:final value):
          final allHabits = value.cast<Habit>();

          // Create a map of premade habit ID to premade habit for quick lookup
          final premadeHabitMap = {
            for (final premadeHabit in syncedPremadeHabits)
              premadeHabit.id: premadeHabit,
          };

          // Find habits that reference synced premade habits
          // Exclude the original published habit that was used to create the premade habit
          final habitsToUpdate = allHabits.where((habit) {
            return habit.premadeHabitId != null &&
                premadeHabitMap.containsKey(habit.premadeHabitId) &&
                !habit.isPublished; // Don't update the original published habit
          }).toList();

          if (habitsToUpdate.isEmpty) {
            // No local habits reference the synced premade habits
            return const Success(null);
          }

          // Update each habit with properties from its premade habit
          for (final habit in habitsToUpdate) {
            final premadeHabit = premadeHabitMap[habit.premadeHabitId!];
            if (premadeHabit == null) continue;

            // Skip update if nothing actually changed
            if (_matchesPremadeHabit(habit, premadeHabit)) continue;

            // Update only habit properties (not unit, intervals, etc.)
            final updatedHabit = habit.copyWith(
              name: premadeHabit.name,
              description: premadeHabit.description,
              isBadHabit: premadeHabit.isBadHabit,
              habitIcon: premadeHabit.habitIcon,
              statStrength: premadeHabit.statStrength,
              statIntelligence: premadeHabit.statIntelligence,
              statSocial: premadeHabit.statSocial,
              statVitality: premadeHabit.statVitality,
              statClarity: premadeHabit.statClarity,
              statCharisma: premadeHabit.statCharisma,
              statWillpower: premadeHabit.statWillpower,
              // Keep existing: habitUnit, habitIntervals, completionLogs, etc.
            );

            await habitRepository.update(updatedHabit);
          }

          return const Success(null);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update local habits from premade habits';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }

  bool _matchesPremadeHabit(Habit habit, PremadeHabit premadeHabit) {
    return habit.name == premadeHabit.name &&
        habit.description == premadeHabit.description &&
        habit.isBadHabit == premadeHabit.isBadHabit &&
        habit.habitIcon == premadeHabit.habitIcon &&
        habit.statStrength == premadeHabit.statStrength &&
        habit.statIntelligence == premadeHabit.statIntelligence &&
        habit.statSocial == premadeHabit.statSocial &&
        habit.statVitality == premadeHabit.statVitality &&
        habit.statClarity == premadeHabit.statClarity &&
        habit.statCharisma == premadeHabit.statCharisma &&
        habit.statWillpower == premadeHabit.statWillpower;
  }
}
