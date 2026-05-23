import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// author-only unpublish, backend keeps the record so existing users still see it
@injectable
class ArchivePublishedHabitUseCase implements UseCase<void, String> {
  ArchivePublishedHabitUseCase(
    this._remoteDbDataSource,
    this._habitRepository,
    this._premadeHabitRepository,
    this._habitIntervalRepository,
    this._habitUnitRepository,
    this._unitOfWork,
    this._analyticsService,
    this._authRepository,
  );
  final RemoteDbDataSource _remoteDbDataSource;
  final AuthRepository _authRepository;
  final HabitRepository _habitRepository;
  final PremadeHabitRepository _premadeHabitRepository;
  final HabitIntervalRepository _habitIntervalRepository;
  final HabitUnitRepository _habitUnitRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<void>> call(String premadeHabitId) async {
    LoggerService.logDebug(
      'ArchivePublishedHabitUseCase: archiving premadeHabit=$premadeHabitId',
    );
    if (_authRepository.isCurrentUserAnonymous()) {
      return const Failure('This action requires an account');
    }

    try {
      final response = await _remoteDbDataSource.archivePublishedHabit(
        premadeHabitId,
      );

      switch (response) {
        case Success():
          LoggerService.logDebug(
            'Successfully archived published habit: $premadeHabitId',
          );

          unawaited(
            _analyticsService.logEvent(
              const AnalyticsEvent.habitArchived(),
            ),
          );

          await _updateAllHabitsAsUnpublished(premadeHabitId);

          await _deletePremadeHabitLocalCopy(premadeHabitId);

          return const Success(null);

        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to archive published habit';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }

  // clears premadeHabitId on all local habits that used this premade, unpublishes the original
  Future<void> _updateAllHabitsAsUnpublished(String premadeHabitId) async {
    try {
      final allHabitsResult = await _habitRepository.getSnapshot();
      switch (allHabitsResult) {
        case Success(value: final allHabits):
          final habitsToUpdate = allHabits
              .where((habit) => habit.premadeHabitId == premadeHabitId)
              .toList();

          if (habitsToUpdate.isEmpty) {
            return;
          }

          for (final habit in habitsToUpdate) {
            final updatedHabit = habit.copyWith(
              isPublished: false,
              premadeHabitId: null,
            );
            await _habitRepository.updateWithNulls(updatedHabit);
          }

        case Failure(:final message):
          LoggerService.logWarning('Failed to get habits to update: $message');
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Error updating local habits after unpublish',
        e,
        stackTrace,
      );
    }
  }

  Future<void> _deletePremadeHabitLocalCopy(String premadeHabitId) async {
    try {
      await _unitOfWork.transaction(() async {
        final premadeHabitResult = await _premadeHabitRepository.getById(
          premadeHabitId,
        );

        if (premadeHabitResult is Success<PremadeHabit>) {
          final premadeHabit = premadeHabitResult.value;

          for (final interval in premadeHabit.habitIntervals) {
            if (interval.isTemplate) {
              final deleteResult = await _habitIntervalRepository.delete(
                interval.id,
              );
              switch (deleteResult) {
                case Failure(:final message):
                  LoggerService.logWarning(
                    'Failed to delete template interval ${interval.id}: $message',
                  );
                case Success():
                  break;
              }
            }
          }

          // drop the template unit only if it is a non-global custom unit
          final templateUnit = premadeHabit.habitUnit;
          if (templateUnit.isTemplate &&
              !templateUnit.isGlobal &&
              templateUnit.unitType == UnitType.custom) {
            final deleteResult = await _habitUnitRepository.delete(
              templateUnit.id,
            );
            switch (deleteResult) {
              case Failure(:final message):
                LoggerService.logWarning(
                  'Failed to delete template custom unit ${templateUnit.id}: $message',
                );
              case Success():
                break;
            }
          }

          final premadeHabitDeleteResult = await _premadeHabitRepository.delete(
            premadeHabitId,
          );
          switch (premadeHabitDeleteResult) {
            case Failure(:final message):
              LoggerService.logWarning(
                'Failed to delete premade habit $premadeHabitId: $message',
              );
            case Success():
              break;
          }
        }
      });
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Error deleting premade habit local copy',
        e,
        stackTrace,
      );
    }
  }
}
