import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/events/premade_habit_change_event_payload.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// cuts the link to the premade so the habit becomes fully editable
// and stops receiving updates from the source
@injectable
class UnlinkPremadeHabitUseCase implements UseCase<void, Habit> {
  UnlinkPremadeHabitUseCase({
    required this.habitRepository,
    required this.habitIntervalRepository,
    required this.userEventRepository,
    required this.premadeHabitRepository,
    required this.habitUnitRepository,
    required UnitOfWork unitOfWork,
  }) : _unitOfWork = unitOfWork;
  final HabitRepository habitRepository;
  final HabitIntervalRepository habitIntervalRepository;
  final UserEventRepository userEventRepository;
  final PremadeHabitRepository premadeHabitRepository;
  final HabitUnitRepository habitUnitRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(Habit habit) async {
    LoggerService.logDebug(
      'UnlinkPremadeHabitUseCase: unlinking habit=${habit.id} '
      'fromPremade=${habit.premadeHabitId}',
    );
    try {
      if (habit.premadeHabitId == null) {
        return const Failure('Habit is not linked to a premade habit');
      }

      final premadeHabitId = habit.premadeHabitId!;

      final premadeHabitResult = await premadeHabitRepository.getById(
        premadeHabitId,
      );

      final premadeHabit = switch (premadeHabitResult) {
        Success(value: final value) => value,
        Failure(:final message) => throw Exception(
          'Failed to get premade habit: $message',
        ),
      };

      // only custom published habits can be unlinked, default ones have no author
      if (premadeHabit.author == null) {
        return const Failure(
          'Cannot unlink from default premade habits. Only custom published habits can be unlinked.',
        );
      }

      return await _unitOfWork.transaction(() async {
        final updatedHabit = habit.copyWith(
          premadeHabitId: null,
          isPublished: false,
        );
        final updateResult = await habitRepository.updateWithNulls(
          updatedHabit,
        );
        switch (updateResult) {
          case Failure(:final message):
            throw Exception('Failed to update habit: $message');
          case Success():
            break;
        }

        LoggerService.logDebug(
          'Unlinked habit ${habit.id} from premade habit $premadeHabitId',
        );

        // cloned unit becomes a normal user unit, mapper will start encrypting its name
        final habitUnit = habit.habitUnit;
        if (habitUnit.isClonedFromPremade &&
            !habitUnit.isTemplate &&
            !habitUnit.isGlobal) {
          final updatedUnit = habitUnit.copyWith(
            isClonedFromPremade: false,
          );

          await habitUnitRepository.update(updatedUnit);
        }

        final payload = PremadeHabitChangeEventPayload(
          habitId: premadeHabitId,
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

        // optimistic decrement, backend will reconcile on sync
        await premadeHabitRepository.changeUsageCount(premadeHabitId, -1);

        await _deletePremadeHabitLocalCopy(premadeHabitId, premadeHabit);

        return const Success(null);
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to unlink premade habit';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }

  Future<void> _deletePremadeHabitLocalCopy(
    String premadeHabitId,
    PremadeHabit premadeHabit,
  ) async {
    LoggerService.logDebug(
      'Deleting local copy of premade habit: $premadeHabitId',
    );

    for (final interval in premadeHabit.habitIntervals) {
      if (interval.isTemplate) {
        await habitIntervalRepository.delete(interval.id);
      }
    }

    // drop the template unit only if it is a non-global custom unit
    final templateUnit = premadeHabit.habitUnit;
    if (templateUnit.isTemplate &&
        !templateUnit.isGlobal &&
        templateUnit.unitType == UnitType.custom) {
      await habitUnitRepository.delete(templateUnit.id);
    }

    await premadeHabitRepository.delete(premadeHabitId);
  }
}
