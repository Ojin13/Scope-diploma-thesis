import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/sync/sync_service.dart';
import 'package:scope/features/goals/domain/usecases/notification/reschedule_all_retrospection_reminders_usecase.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope/features/habits/domain/models/events/username_changed_event_payload.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_reminder_constants.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope/features/habits/domain/usecases/notification/schedule_habit_reminder_usecase.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_core/layers/domain/services/settings_facade.dart';
import 'package:scope_core/layers/domain/usecases/settings/set_task_indicator_setting_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/user_modification_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/update_current_user_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'settings_bloc_event.dart';
part 'settings_bloc_state.dart';
part 'settings_bloc.freezed.dart';

@singleton
class SettingsBloc extends Bloc<SettingsBlocEvent, SettingsBlocState> {
  SettingsBloc({
    required SettingsFacade settingsFacade,
    required SnackBarService snackBarService,
    required ScheduleHabitReminderUseCase scheduleHabitReminderUseCase,
    required NotificationRepository notificationRepository,
    required RemoteConfigRepository remoteConfigRepository,
    required UpdateCurrentUserUsecase updateCurrentUserUsecase,
    required UserEventRepository userEventRepository,
    required ReconcileHabitNotificationsUseCase
    reconcileHabitNotificationsUseCase,
    required RescheduleAllRetrospectionRemindersUseCase
    rescheduleAllRetrospectionRemindersUseCase,
  }) : _settingsFacade = settingsFacade,
       _reconcileHabitNotificationsUseCase = reconcileHabitNotificationsUseCase,
       _rescheduleAllRetrospectionRemindersUseCase =
           rescheduleAllRetrospectionRemindersUseCase,
       _snackBarService = snackBarService,
       _scheduleHabitReminderUseCase = scheduleHabitReminderUseCase,
       _notificationRepository = notificationRepository,
       _remoteConfigRepository = remoteConfigRepository,
       _updateCurrentUserUsecase = updateCurrentUserUsecase,
       _userEventRepository = userEventRepository,
       super(SettingsBlocState(settings: Settings.defaultSettings())) {
    on<SettingsBlocEvent>(_onEvent);
    on<_UpdateUsernameEvent>(
      _onUpdateUsername,
      transformer: (events, mapper) => events
          .debounceTime(const Duration(milliseconds: 800))
          .flatMap(mapper),
    );

    add(const SettingsBlocEvent.watchSettingsStream());
    add(const SettingsBlocEvent.initSettings());
    add(const SettingsBlocEvent.watchAppConfig());
  }
  final SettingsFacade _settingsFacade;
  final SnackBarService _snackBarService;
  final ScheduleHabitReminderUseCase _scheduleHabitReminderUseCase;
  final ReconcileHabitNotificationsUseCase _reconcileHabitNotificationsUseCase;
  final NotificationRepository _notificationRepository;
  final RemoteConfigRepository _remoteConfigRepository;
  final UpdateCurrentUserUsecase _updateCurrentUserUsecase;
  final UserEventRepository _userEventRepository;
  final RescheduleAllRetrospectionRemindersUseCase
  _rescheduleAllRetrospectionRemindersUseCase;

  Future<void> _onEvent(
    SettingsBlocEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    await event.map(
      setTheme: (e) => _onSetTheme(e, emit),
      setAnalyticsConsent: (e) => _onSetAnalyticsConsent(e, emit),
      setHabitReminderEnabled: (e) => _onSetHabitReminderEnabled(e, emit),
      setHabitReminderTime: (e) => _onSetHabitReminderTime(e, emit),
      setQuestNotificationsEnabled: (e) =>
          _onSetQuestNotificationsEnabled(e, emit),
      setRetrospectionRemindersEnabled: (e) =>
          _onSetRetrospectionRemindersEnabled(e, emit),
      resetSyncTime: (e) => _onResetSyncTime(e, emit),
      initSettings: (e) => _onInitSettings(e, emit),
      watchSettingsStream: (e) => _watchSettingsStream(e, emit),
      watchAppConfig: (e) => _onWatchAppConfig(e, emit),
      setTaskIndicatorSetting: (e) => _onSetTaskIndicatorSetting(e, emit),
      // handled by the dedicated debounced handler
      updateUsername: (_) => Future<void>.value(),
    );
  }

  Future<void> _onSetTheme(
    _SetThemeEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade.changeThemeUseCase(event.themeMode);

    if (result is Failure) {
      _snackBarService.showSnackBar(
        message: 'Failed to change theme',
        type: SnackBarType.error,
        tryAgainCallback: () {
          if (isClosed) return;
          add(event);
        },
      );
    }
  }

  Future<void> _onSetAnalyticsConsent(
    _SetAnalyticsConsentEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade.setAnalyticsConsentUseCase(
      event.isEnabled,
    );

    if (result is Failure) {
      _snackBarService.showSnackBar(
        message: 'Failed to update analytics preference.',
        type: SnackBarType.error,
        tryAgainCallback: () {
          if (isClosed) return;
          add(event);
        },
      );
    }
  }

  Future<void> _watchSettingsStream(
    _WatchSettingsStreamEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    await emit.forEach(
      _settingsFacade.settingsService.settingsStream,
      onData: (Settings settings) {
        return state.copyWith(settings: settings);
      },
    );
  }

  Future<void> _onSetHabitReminderEnabled(
    _SetHabitReminderEnabledEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade.setHabitReminderEnabledUseCase(
      event.isEnabled,
    );

    if (result is Failure) {
      _snackBarService.showSnackBar(
        message: 'Failed to update notification preference.',
        type: SnackBarType.error,
        tryAgainCallback: () {
          if (isClosed) return;
          add(event);
        },
      );
      return;
    }

    await _scheduleHabitReminderUseCase();

    // per-habit groups depend on the daily reminder flag
    await _reconcileHabitNotificationsUseCase();
  }

  Future<void> _onSetHabitReminderTime(
    _SetHabitReminderTimeEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade.setHabitReminderTimeUseCase(
      minuteOfDay: event.minuteOfDay,
    );

    if (result is Failure) {
      _snackBarService.showSnackBar(
        message: 'Failed to update reminder time.',
        type: SnackBarType.error,
        tryAgainCallback: () {
          if (isClosed) return;
          add(event);
        },
      );
      return;
    }

    // cancel old, schedule new
    await _notificationRepository.cancelNotification(
      habitReminderNotificationId,
    );
    await _scheduleHabitReminderUseCase();

    await _reconcileHabitNotificationsUseCase();
  }

  Future<void> _onInitSettings(
    _InitSettingsEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade.initializeAppSettingsUseCase(
      NoParams(),
    );

    if (result is Failure) {
      _snackBarService.showSnackBar(
        message: 'Failed to initialize application settings.',
        type: SnackBarType.error,
        tryAgainCallback: () {
          if (isClosed) return;
          add(event);
        },
      );
    }
  }

  Future<void> _onSetQuestNotificationsEnabled(
    _SetQuestNotificationsEnabledEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade.setQuestNotificationsEnabledUseCase(
      event.isEnabled,
    );

    if (result is Failure) {
      _snackBarService.showSnackBar(
        message: 'Failed to update notification preference.',
        type: SnackBarType.error,
        tryAgainCallback: () {
          if (isClosed) return;
          add(event);
        },
      );
    }
  }

  Future<void> _onSetRetrospectionRemindersEnabled(
    _SetRetrospectionRemindersEnabledEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade
        .setRetrospectionRemindersEnabledUseCase(event.isEnabled);

    if (result is Failure) {
      _snackBarService.showSnackBar(
        message: 'Failed to update notification preference.',
        type: SnackBarType.error,
        tryAgainCallback: () {
          if (isClosed) return;
          add(event);
        },
      );
      return;
    }

    if (!event.isEnabled) {
      // drop any OS-scheduled retrospection notifications
      await _notificationRepository.cancelNotificationsByPayloadPrefix(
        retrospectionReminderPayloadPrefix,
      );
    } else {
      // walk all sub-goals with reflections on and reschedule
      await _rescheduleAllRetrospectionRemindersUseCase();
    }
  }

  Future<void> _onResetSyncTime(
    _ResetSyncTimeEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade.resetLastSyncTimeUseCase(NoParams());

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Sync time reset. Resyncing all data...',
          type: SnackBarType.success,
        );
        unawaited(getIt<SyncService>().performSync());
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to reset sync time. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(event);
          },
        );
    }
  }

  Future<void> _onWatchAppConfig(
    _WatchAppConfigEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    // seed with cached values, then listen for pushes
    emit(state.copyWith(appConfig: _remoteConfigRepository.getAppConfig()));

    await emit.forEach(
      _remoteConfigRepository.onAppConfigUpdated,
      onData: (AppConfig? appConfig) {
        if (appConfig == null) {
          return state;
        }
        return state.copyWith(appConfig: appConfig);
      },
    );
  }

  Future<void> _onSetTaskIndicatorSetting(
    _SetTaskIndicatorSettingEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    final result = await _settingsFacade.setTaskIndicatorSettingUseCase(
      TaskIndicatorSettingParam(key: event.key, value: event.value),
    );

    if (result is Failure) {
      _snackBarService.showSnackBar(
        message: 'Failed to update indicator preference.',
        type: SnackBarType.error,
        tryAgainCallback: () {
          if (isClosed) return;
          add(event);
        },
      );
    }
  }

  Future<void> _onUpdateUsername(
    _UpdateUsernameEvent event,
    Emitter<SettingsBlocState> emit,
  ) async {
    try {
      final result = await _updateCurrentUserUsecase(
        UserModificationDto(userName: event.username),
      );

      switch (result) {
        case Success():
          await _userEventRepository.create(
            UserEvent(
              id: createUuid(),
              eventType: UserEventType.usernameChanged,
              eventData: jsonEncode(
                UsernameChangedEventPayload(
                  username: event.username,
                ).toJson(),
              ),
              isDeleted: false,
            ),
          );

          _snackBarService.showSnackBar(
            message: 'Username updated successfully.',
            type: SnackBarType.success,
          );
        case Failure():
          _snackBarService.showSnackBar(
            message: 'Failed to update username. Please try again.',
            type: SnackBarType.error,
            tryAgainCallback: () {
              if (isClosed) return;
              add(SettingsBlocEvent.updateUsername(username: event.username));
            },
          );
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update username';
      LoggerService.logError(msg, e, stackTrace);
      _snackBarService.showSnackBar(
        message: 'Failed to update username. Please try again.',
        type: SnackBarType.error,
      );
    }
  }
}
