import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:scope/app/services/user_event_service.dart';
import 'package:scope/app/sync/adapters/sync_adapter.dart';
import 'package:scope/app/sync/cleanup_ephemeral_entities_usecase.dart';
import 'package:scope/app/sync/helpers/local_repositories_factory.dart';
import 'package:scope/app/sync/helpers/sync_service_formatter.dart';
import 'package:scope/app/sync/helpers/sync_service_local_operations.dart';
import 'package:scope/app/sync/helpers/sync_service_logger.dart';
import 'package:scope/app/sync/helpers/sync_service_traces.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_local_habits_from_premade_habits_usecase.dart';
import 'package:scope/features/habits/domain/usecases/refresh_user_real_life_stats_usecase.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/performance/performance_constants.dart';
import 'package:scope_core/services/performance/performance_service.dart';
import 'package:scope_core/services/settings_service.dart';

enum SyncStatus { idle, syncing, error }

class SyncService {
  factory SyncService({
    required LocalDataSourcesMap localDataSources,
    required SettingsService settingsService,
    required SettingsRepository settingsRepository,
    required RemoteDbDataSource remoteDataSource,
    required AppDatabase database,
    required EncryptionService encryptionService,
    required SecureStorageRepository secureStorageRepository,
    required UserEventService userEventService,
    required UpdateLocalHabitsFromPremadeHabitsUseCase
    updateLocalHabitsFromPremadeHabitsUseCase,
    required RefreshUserRealLifeStatsUseCase refreshUserRealLifeStatsUseCase,
    required PerformanceService performanceService,
    required AuthRepository authRepository,
    required UserRepository userRepository,
    required CrashlyticsService crashlyticsService,
    required List<SyncAdapter> syncAdapters,
    required CleanupEphemeralEntitiesUseCase cleanupEphemeralEntitiesUseCase,
    bool logSyncProgress = true,
  }) {
    return _instance ??= SyncService._internal(
      localDataSources: localDataSources,
      settingsService: settingsService,
      settingsRepository: settingsRepository,
      remoteDataSource: remoteDataSource,
      database: database,
      encryptionService: encryptionService,
      secureStorageRepository: secureStorageRepository,
      userEventService: userEventService,
      updateLocalHabitsFromPremadeHabitsUseCase:
          updateLocalHabitsFromPremadeHabitsUseCase,
      refreshUserRealLifeStatsUseCase: refreshUserRealLifeStatsUseCase,
      performanceService: performanceService,
      authRepository: authRepository,
      userRepository: userRepository,
      crashlyticsService: crashlyticsService,
      syncAdapters: syncAdapters,
      cleanupEphemeralEntitiesUseCase: cleanupEphemeralEntitiesUseCase,
      logSyncProgress: logSyncProgress,
    );
  }

  SyncService._internal({
    required this.localDataSources,
    required this.settingsService,
    required this.settingsRepository,
    required this.remoteDataSource,
    required this.database,
    required this.encryptionService,
    required this.secureStorageRepository,
    required this.userEventService,
    required this.updateLocalHabitsFromPremadeHabitsUseCase,
    required this.refreshUserRealLifeStatsUseCase,
    required this.performanceService,
    required this.authRepository,
    required this.userRepository,
    required this.crashlyticsService,
    required this.syncAdapters,
    required this.cleanupEphemeralEntitiesUseCase,
    this.logSyncProgress = true,
  });

  final LocalDataSourcesMap localDataSources;
  final RemoteDbDataSource remoteDataSource;
  final SettingsRepository settingsRepository;
  final SettingsService settingsService;
  final AppDatabase database;
  final EncryptionService encryptionService;
  final SecureStorageRepository secureStorageRepository;
  final UserEventService userEventService;
  final UpdateLocalHabitsFromPremadeHabitsUseCase
  updateLocalHabitsFromPremadeHabitsUseCase;
  final RefreshUserRealLifeStatsUseCase refreshUserRealLifeStatsUseCase;
  final PerformanceService performanceService;
  final AuthRepository authRepository;
  final UserRepository userRepository;
  final CrashlyticsService crashlyticsService;
  final List<SyncAdapter> syncAdapters;
  final CleanupEphemeralEntitiesUseCase cleanupEphemeralEntitiesUseCase;
  final bool logSyncProgress;

  static SyncService? _instance;

  static const _maxSyncRetries = 3;

  SyncStatus _status = SyncStatus.idle;
  SyncStatus get status => _status;
  bool _syncAgainAfterCompletion = false;
  int _syncRetryCount = 0;

  // Override in tests to skip real delays during retry backoff.
  @visibleForTesting
  Duration Function(int retryCount)? retryDelayOverride;

  // Fires on 409 RESET_REQUIRED. Arg is the server's User.ResetAt - null
  // when the 409 came from the events endpoint (no field in that body).
  // Wired in injectable.dart to dispatch to AuthBloc. Callback keeps
  // SyncService bloc-agnostic.
  void Function(DateTime? serverResetAtUtc)? onResetRequired;

  // Fires on 409 ACCOUNT_DELETED - backend user was deleted on another
  // device. Wired in injectable.dart to AuthBloc full sign-out.
  VoidCallback? onAccountDeleted;

  // All data is encrypted client-side before sending.
  Future<Result<void>> performSync({bool isRetry = false}) async {
    final traces = SyncServiceTraces(performanceService);
    final syncFormatter = SyncServiceFormatter(
      syncAdapters: syncAdapters,
      encryptionService: encryptionService,
    );

    if (_status == SyncStatus.syncing) {
      LoggerService.logDebug(
        'Sync request received but sync is already in progress',
      );
      _syncAgainAfterCompletion = true;
      return const Failure('Sync already in progress');
    }

    // Reserve the slot before any await so two concurrent calls can't both
    // pass the guard above and run in parallel.
    _status = SyncStatus.syncing;

    if (!isRetry) {
      _syncRetryCount = 0;
    }

    if (authRepository.isCurrentUserAnonymous()) {
      LoggerService.logWarning(
        'Sync blocked: Anonymous or unauthenticated user',
      );
      _status = SyncStatus.idle;
      return const Failure('Sync requires an authenticated account');
    }

    // Skip sync while the user is on the key recovery page.
    final keyResult = await secureStorageRepository.getEncryptionKey();
    if (keyResult.getValue() == null) {
      LoggerService.logWarning('Sync blocked: No encryption key available');
      _status = SyncStatus.idle;
      return const Failure('Encryption key required for sync');
    }

    final syncStopwatch = Stopwatch()..start();
    final previousSyncTime = (await settingsRepository.getLastSyncTime())
        .getOrDefault(DateTime.fromMillisecondsSinceEpoch(0).toUtc());
    if (previousSyncTime.millisecondsSinceEpoch == 0) {
      LoggerService.logDebug('Sync started (first sync, isRetry=$isRetry)');
    } else {
      final ageMinutes = DateTime.now()
          .toUtc()
          .difference(previousSyncTime)
          .inMinutes;
      LoggerService.logDebug(
        'Sync started (lastSync=${ageMinutes}m ago, isRetry=$isRetry)',
      );
    }

    final syncTraceId = await traces.startSyncTrace();

    try {
      // Recompute real-life stats so the payload includes fresh values.
      // Non-critical, failures are logged but don't block sync.
      await refreshUserRealLifeStatsUseCase.call();

      final collectTraceId = await traces.startPhaseTrace(
        PerformanceConstants.syncPhaseCollectChanges,
      );

      final allPendingChangesResult =
          await SyncServiceLocalOperations.getPendingChangesFromAllTables(
            localDataSources,
          );

      await traces.stopPhaseTrace(collectTraceId);

      switch (allPendingChangesResult) {
        case Failure():
          {
            await traces.markSyncFailure(
              syncTraceId,
              PerformanceSyncErrorType.collectPhase,
            );
            _markFailedSyncForCrashlytics();
            _status = SyncStatus.error;
            unawaited(checkNewSyncRequest());
            return allPendingChangesResult;
          }
        case Success(:final value):
          {
            final pendingChanges = value;

            // Null = never synced; epoch = forced full resync on an
            // established device. The fresh-device branch below distinguishes
            // them. Request DTO sends epoch when null (backend requires
            // non-null LastSyncTime).
            final lastSyncTimeRaw = (await settingsRepository.getLastSyncTime())
                .getValue();
            final lastSyncTime =
                lastSyncTimeRaw ??
                DateTime.fromMillisecondsSinceEpoch(0).toUtc();

            // Per-device reset cursor. Null = never reset on this device;
            // backend treats it as older than any ResetAt and 409s if set.
            final clientResetAtUtc = await database.userDao
                .getCurrentUserLastResetAtUtc();

            final encryptTraceId = await traces.startPhaseTrace(
              PerformanceConstants.syncPhaseEncrypt,
            );

            final dtosMap = await syncFormatter.buildSyncDtos(pendingChanges);

            if (logSyncProgress) {
              SyncServiceLogger.logItemsSent(
                dtoMap: dtosMap,
                syncAdapters: syncAdapters,
              );
              SyncServiceLogger.logPendingSampleIds(
                pendingChanges: pendingChanges,
              );
            }

            await traces.stopPhaseTrace(encryptTraceId);

            final networkTraceId = await traces.startPhaseTrace(
              PerformanceConstants.syncPhaseNetwork,
            );

            final request = syncFormatter.assembleRequestDto(
              dtosMap,
              lastSyncTime,
              clientResetAtUtc: clientResetAtUtc,
            );
            // Dio's per-stage timeouts don't cover interceptor work before
            // the request hits the wire. This outer cap prevents a hang
            // from wedging _status on syncing indefinitely.
            final syncResult = await remoteDataSource
                .syncChanges(request)
                .timeout(const Duration(seconds: 45));

            await traces.stopPhaseTrace(networkTraceId);

            switch (syncResult) {
              case SyncChangesResetRequired(:final serverResetAtUtc):
                {
                  // Fresh device (never observed a reset, baseline cursor):
                  // nothing local to wipe, no context for the snackbar.
                  // Adopt the server's ResetAt and retry inline so we don't
                  // preempt flows like the post-reset recovery-code screen.
                  // clientResetAtUtc==null skips established-device forced
                  // resync cases, which keep lastResetAtUtc through the reset.
                  final epoch = DateTime.fromMillisecondsSinceEpoch(0).toUtc();
                  final hasBaselineSyncCursor =
                      lastSyncTimeRaw == null ||
                      lastSyncTimeRaw.isAtSameMomentAs(epoch);
                  final isFreshDevice =
                      clientResetAtUtc == null &&
                      hasBaselineSyncCursor &&
                      serverResetAtUtc != null;
                  if (isFreshDevice) {
                    LoggerService.logDebug(
                      'Fresh-device RESET_REQUIRED: adopting '
                      'serverResetAtUtc and retrying sync inline',
                    );
                    final adoptResult = await userRepository
                        .setCurrentUserLastResetAtUtc(serverResetAtUtc);
                    if (adoptResult is Failure) {
                      LoggerService.logErrorToCrashlytics(
                        message:
                            'Fresh-device reset adoption failed: '
                            '${adoptResult.getFailureMessage()}',
                      );
                      // Fall through to the heavy path rather than loop.
                    } else {
                      _status = SyncStatus.idle;
                      return performSync(isRetry: true);
                    }
                  }

                  // Established device: ghost rows would resurrect on the
                  // server. Run the full remote-reset flow.
                  LoggerService.logWarning(
                    'Sync blocked: RESET_REQUIRED from server',
                  );
                  _status = SyncStatus.idle;
                  onResetRequired?.call(serverResetAtUtc);
                  return const Failure(
                    'Reset required',
                    errorCode: ApiErrorCode.resetRequired,
                  );
                }
              case SyncChangesAccountDeleted():
                {
                  // Full sign-out - no retry will ever succeed.
                  LoggerService.logWarning(
                    'Sync blocked: ACCOUNT_DELETED from server',
                  );
                  _status = SyncStatus.idle;
                  onAccountDeleted?.call();
                  return const Failure(
                    'Account deleted',
                    errorCode: ApiErrorCode.accountDeleted,
                  );
                }
              case SyncChangesFailed(:final message, :final errorCode):
                {
                  await traces.markSyncFailure(
                    syncTraceId,
                    PerformanceSyncErrorType.network,
                  );
                  _markFailedSyncForCrashlytics();
                  _status = SyncStatus.error;
                  _requestSyncRetry();
                  unawaited(checkNewSyncRequest());
                  return Failure(message, errorCode: errorCode);
                }
              case SyncChangesSucceeded(response: final value):
                {
                  final decryptTraceId = await traces.startPhaseTrace(
                    PerformanceConstants.syncPhaseDecrypt,
                  );

                  final formattedResult = await syncFormatter.formatSyncResult(
                    value,
                  );

                  await traces.stopPhaseTrace(decryptTraceId);

                  if (logSyncProgress) {
                    SyncServiceLogger.logItemsReceived(
                      result: formattedResult,
                      sentDtoMap: dtosMap,
                      syncAdapters: syncAdapters,
                    );
                  }

                  final upsertTraceId = await traces.startPhaseTrace(
                    PerformanceConstants.syncPhaseUpsert,
                  );

                  final handleResult =
                      await SyncServiceLocalOperations.handleSyncResult(
                        syncResult: formattedResult,
                        database: database,
                        localDataSources: localDataSources,
                        settingsRepository: settingsRepository,
                        settingsService: settingsService,
                        userRepository: userRepository,
                        updateLocalHabitsFromPremadeHabits:
                            updateLocalHabitsFromPremadeHabitsUseCase,
                      );

                  await traces.stopPhaseTrace(upsertTraceId);

                  if (handleResult is Failure) {
                    _markFailedSyncForCrashlytics();
                    _status = SyncStatus.error;
                    _requestSyncRetry();
                    unawaited(checkNewSyncRequest());
                    return handleResult;
                  }

                  // Surfaces "items keep being re-sent" - any row still
                  // needsSync=true after upsert will re-send next cycle.
                  if (logSyncProgress) {
                    await SyncServiceLogger.logPostSyncResiduals(
                      localDataSources: localDataSources,
                      syncAdapters: syncAdapters,
                    );
                  }

                  // If any events get confirmed, sync again so local and
                  // remote end up consistent.
                  final confirmedEvents = await userEventService
                      .syncPendingEvents();

                  switch (confirmedEvents) {
                    case Success(:final value):
                      {
                        if (value > 0) {
                          _syncAgainAfterCompletion = true;
                        }
                      }
                    case Failure(:final errorCode)
                        when errorCode == ApiErrorCode.resetRequired:
                      {
                        // Local reset flow will wipe the event queue too.
                        LoggerService.logWarning(
                          'Events upload blocked: RESET_REQUIRED from server',
                        );
                        _status = SyncStatus.idle;
                        // Events 409 body has no serverResetAtUtc; the next
                        // post-reset sync picks up the authoritative value.
                        onResetRequired?.call(null);
                        return const Failure('Account reset required');
                      }
                    case Failure(:final errorCode)
                        when errorCode == ApiErrorCode.accountDeleted:
                      {
                        LoggerService.logWarning(
                          'Events upload blocked: ACCOUNT_DELETED from server',
                        );
                        _status = SyncStatus.idle;
                        onAccountDeleted?.call();
                        return const Failure('Account deleted');
                      }
                    case Failure():
                    // continue without re-syncing
                  }

                  await traces.markSyncSuccess(syncTraceId);

                  syncStopwatch.stop();
                  LoggerService.logDebug(
                    'Sync completed in ${syncStopwatch.elapsedMilliseconds}ms',
                  );
                  _markSuccessfulSyncForCrashlytics();

                  // Failures are logged inside the use-case and must not
                  // fail the sync.
                  await cleanupEphemeralEntitiesUseCase(NoParams());

                  _status = SyncStatus.idle;
                  unawaited(checkNewSyncRequest());
                  return handleResult;
                }
            }
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Sync failed';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );

      await traces.markSyncFailure(
        syncTraceId,
        PerformanceSyncErrorType.exception,
      );

      _markFailedSyncForCrashlytics();

      _status = SyncStatus.error;
      unawaited(checkNewSyncRequest());
      return const Failure(msg);
    } finally {
      // Belt-and-suspenders: catches non-Exception escapes (Error subtypes,
      // cancellation) that would otherwise leak _status as syncing and
      // permanently block the guard at the top of performSync.
      if (_status == SyncStatus.syncing) {
        _status = SyncStatus.error;
        _markFailedSyncForCrashlytics();
        unawaited(checkNewSyncRequest());
      }
    }
  }

  void _markSuccessfulSyncForCrashlytics() {
    unawaited(
      crashlyticsService.setLastSync(
        time: DateTime.now().toUtc(),
        success: true,
      ),
    );
  }

  void _markFailedSyncForCrashlytics() {
    unawaited(
      crashlyticsService.setLastSync(
        time: DateTime.now().toUtc(),
        success: false,
      ),
    );
  }

  Future<Result<void>> checkNewSyncRequest() async {
    if (_syncAgainAfterCompletion) {
      _syncAgainAfterCompletion = false;

      // Exponential backoff: 1s, 2s, 4s for retries 1–3.
      if (_syncRetryCount > 0) {
        final delay =
            retryDelayOverride?.call(_syncRetryCount) ??
            Duration(seconds: 1 << (_syncRetryCount - 1));
        LoggerService.logDebug('Sync retry $_syncRetryCount in $delay');
        await Future<void>.delayed(delay);
      }

      return performSync(isRetry: true);
    }

    // Preserve error state so the UI can show sync failure.
    if (_status != SyncStatus.error) {
      _status = SyncStatus.idle;
    }
    return const Success(null);
  }

  void _requestSyncRetry() {
    if (_syncRetryCount < _maxSyncRetries) {
      _syncRetryCount++;
      _syncAgainAfterCompletion = true;
    } else {
      LoggerService.logErrorToCrashlytics(
        message: 'Sync failed after $_maxSyncRetries retries, giving up',
      );
    }
  }

  Future<void> resetLastSyncTime() async {
    _syncRetryCount = 0;
    await settingsRepository.setLastSyncTime(
      time: DateTime.fromMillisecondsSinceEpoch(0).toUtc(),
    );
    settingsService.updateSettingsStream(
      lastSyncTime: DateTime.fromMillisecondsSinceEpoch(0).toUtc(),
    );
  }

  // Test-only.
  static void resetInstance() {
    _instance = null;
  }
}
