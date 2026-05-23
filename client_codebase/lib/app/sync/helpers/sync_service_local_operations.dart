import 'package:scope/app/sync/formatted_sync_result.dart';
import 'package:scope/app/sync/helpers/local_repositories_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/premade_habit_source_factory.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_local_habits_from_premade_habits_usecase.dart';
import 'package:scope_core/extensions/app_database_extensions.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/result.dart';

class SyncServiceLocalOperations {
  static Future<Result<void>> handleSyncResult({
    required FormattedSyncResult syncResult,
    required AppDatabase database,
    required LocalDataSourcesMap localDataSources,
    required SettingsRepository settingsRepository,
    required SettingsService settingsService,
    required UserRepository userRepository,
    required UpdateLocalHabitsFromPremadeHabitsUseCase
    updateLocalHabitsFromPremadeHabits,
  }) async {
    try {
      // Upsert synced items into local data sources
      final upsertResult = await SyncServiceLocalOperations.upsertRemoteChanges(
        database: database,
        localDataSources: localDataSources,
        syncedItems: syncResult.syncedItems,
      );
      switch (upsertResult) {
        case Failure(:final message):
          return Failure(message);
        case Success():
          break;
      }

      // Update local habits based on synced premade habits
      final syncedPremadeHabits =
          (syncResult.syncedItems[PremadeHabitSourceFactory.dataSourceKey]
                  as List?)
              ?.cast<PremadeHabit>() ??
          [];

      if (syncedPremadeHabits.isNotEmpty) {
        final updateHabitsResult = await updateLocalHabitsFromPremadeHabits(
          syncedPremadeHabits,
        );
        switch (updateHabitsResult) {
          case Failure(:final message):
            LoggerService.logWarning(
              'Failed to update local habits from premade habits: $message',
            );
          // Don't fail the entire sync if this fails, just log it
          case Success():
            // Successfully updated habits
            break;
        }
      }

      // Update last sync time in shared preferences
      await settingsRepository.setLastSyncTime(
        time: syncResult.syncPerformedAt,
      );

      settingsService.updateSettingsStream(
        lastSyncTime: syncResult.syncPerformedAt,
      );

      // Mirror server's `User.ResetAt` into the local user row so the
      // next sync's `clientResetAtUtc` matches. Runs after the user
      // upsert above (which can overwrite the column to null because
      // the local-only field isn't on `UserDto`). Non-fatal on failure -
      // the barrier would 409 with the same timestamp and recover.
      final resetWriteResult = await userRepository
          .setCurrentUserLastResetAtUtc(syncResult.serverResetAtUtc);
      if (resetWriteResult is Failure) {
        LoggerService.logWarning(
          'Failed to persist serverResetAtUtc after sync: '
          '${resetWriteResult.getFailureMessage()}',
        );
      }

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to handle sync result';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  static Future<Result<Map<String, List<BaseModel>>>>
  getPendingChangesFromAllTables(
    LocalDataSourcesMap localDataSources,
  ) async {
    try {
      // Pending changes grouped by table name
      final pendingChanges = <String, List<BaseModel>>{};

      for (final entry in localDataSources.entries) {
        final dataSourceKey = entry.key;
        final dataSource = entry.value;
        final changesResult = await dataSource.getPendingChanges();

        switch (changesResult) {
          case Failure(:final message):
            LoggerService.logWarning(
              'Failed to get pending changes for $dataSourceKey',
            );
            return Failure(message);
          case Success(:final value):
            final changes = value.cast<BaseModel>();

            pendingChanges[dataSourceKey] = changes;
        }
      }

      return Success(pendingChanges);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get pending changes';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  static Future<Result<void>> upsertRemoteChanges({
    required Map<String, List<BaseModel>> syncedItems,
    required AppDatabase database,
    required LocalDataSourcesMap localDataSources,
  }) async {
    return database.executeWithDeferredForeignKeys(() async {
      for (final entry in syncedItems.entries) {
        final dataSourceKey = entry.key;
        final items = entry.value;
        final dataSource = localDataSources[dataSourceKey];

        if (dataSource != null) {
          for (final item in items) {
            final result = await dataSource.upsertFromRemote(item);
            switch (result) {
              case Failure(:final message):
                return Failure('Failed to upsert $dataSourceKey: $message');
              case Success():
                break;
            }
          }
        }
      }

      return const Success(null);
    });
  }
}
