import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/data/mappers/queue_event_mapper.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// Manages user events and syncs them to the backend. Called by SyncService.
@lazySingleton
class UserEventService {
  UserEventService(
    this._userEventRepository,
    this._remoteDataSource,
    this._authRepository,
  );
  final UserEventRepository _userEventRepository;
  final RemoteDbDataSource _remoteDataSource;
  final AuthRepository _authRepository;

  bool _isSyncing = false;

  Future<Result<int>> syncPendingEvents() async {
    if (_isSyncing) {
      LoggerService.logDebug('User event sync already in progress, skipping');
      return const Success(0);
    }

    // Skip event sync for anonymous or unauthenticated users
    if (_authRepository.isCurrentUserAnonymous()) {
      LoggerService.logDebug('Skipping event sync for anonymous user');
      return const Success(0);
    }

    _isSyncing = true;

    try {
      // 1. Get all events
      final pendingResult = await _userEventRepository.getSnapshot();

      switch (pendingResult) {
        case Failure(:final message):
          LoggerService.logError('Failed to get pending events', message);
          return Failure(message);

        case Success(:final value):
          final events = value;

          if (events.isEmpty) {
            LoggerService.logDebug('No pending events to sync');
            return const Success(0);
          }

          // Per-type breakdown - the previous "Syncing N events" line hid
          // what was actually being uploaded. GrantReward (gold/XP/silver)
          // events are the most common cause of "I didn't get rewarded"
          // bug reports; surfacing them here lets us trace the chain.
          final typeBreakdown = <UserEventType, int>{};
          for (final event in events) {
            typeBreakdown[event.eventType] =
                (typeBreakdown[event.eventType] ?? 0) + 1;
          }
          final typeDetails = typeBreakdown.entries
              .map((e) => '${e.key.name}: ${e.value}')
              .join(', ');
          LoggerService.logDebug(
            'Syncing ${events.length} pending events ($typeDetails)',
          );

          // 2. Send events to backend
          final syncResult = await _sendEventsToBackend(events);

          switch (syncResult) {
            case Failure(:final message, :final errorCode):
              LoggerService.logError(
                'Failed to sync events to backend',
                message,
              );
              return Failure(message, errorCode: errorCode);

            case Success(:final value):
              final confirmedIds = value;

              if (confirmedIds.isEmpty) {
                LoggerService.logWarning(
                  'Backend confirmed 0 events, keeping all locally',
                );
                return const Success(0);
              }

              // 3. Delete confirmed events locally
              final deleteResult = await _userEventRepository.deleteByIds(
                confirmedIds,
              );

              switch (deleteResult) {
                case Success():
                  LoggerService.logDebug(
                    'Successfully synced and deleted ${confirmedIds.length} events',
                  );
                  return Success(confirmedIds.length);
                case Failure(:final message):
                  LoggerService.logError(
                    'Failed to delete confirmed events',
                    message,
                  );
                  return Failure(message);
              }
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'User event sync failed';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    } finally {
      _isSyncing = false;
    }
  }

  // Returns the list of confirmed event IDs.
  Future<Result<List<String>>> _sendEventsToBackend(
    List<UserEvent> events,
  ) async {
    try {
      // Convert events to DTOs for API
      final eventDtos = events.map((e) => e.toDto()).toList();

      LoggerService.logDebug('Sending ${eventDtos.length} events to backend');

      // Send events to backend
      final result = await _remoteDataSource.uploadUserEvents(eventDtos);

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to send events to backend';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
