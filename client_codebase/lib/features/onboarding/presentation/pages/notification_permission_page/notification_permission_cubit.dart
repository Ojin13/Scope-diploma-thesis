import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/notification/domain/usecases/check_exact_alarm_permission_usecase.dart';
import 'package:scope/features/notification/domain/usecases/check_notification_permission_usecase.dart';
import 'package:scope/features/notification/domain/usecases/notification_permission_result.dart';
import 'package:scope/features/notification/domain/usecases/open_notification_settings_usecase.dart';
import 'package:scope/features/notification/domain/usecases/request_exact_alarm_permission_usecase.dart';
import 'package:scope/features/notification/domain/usecases/request_notification_permission_usecase.dart';

part 'notification_permission_cubit.freezed.dart';

@freezed
sealed class NotificationPermissionState with _$NotificationPermissionState {
  const factory NotificationPermissionState({
    @Default(true) bool isLoading,
    @Default(false) bool isPermanentlyDenied,
    @Default(false) bool isGranted,
    @Default(true) bool canScheduleExactAlarms,
  }) = _NotificationPermissionState;
}

@injectable
class NotificationPermissionCubit extends Cubit<NotificationPermissionState> {
  NotificationPermissionCubit({
    required CheckNotificationPermissionUseCase
    checkNotificationPermissionUseCase,
    required RequestNotificationPermissionUseCase
    requestNotificationPermissionUseCase,
    required OpenNotificationSettingsUseCase openNotificationSettingsUseCase,
    required CheckExactAlarmPermissionUseCase checkExactAlarmPermissionUseCase,
    required RequestExactAlarmPermissionUseCase
    requestExactAlarmPermissionUseCase,
  }) : _checkNotificationPermissionUseCase = checkNotificationPermissionUseCase,
       _requestNotificationPermissionUseCase =
           requestNotificationPermissionUseCase,
       _openNotificationSettingsUseCase = openNotificationSettingsUseCase,
       _checkExactAlarmPermissionUseCase = checkExactAlarmPermissionUseCase,
       _requestExactAlarmPermissionUseCase = requestExactAlarmPermissionUseCase,
       super(const NotificationPermissionState());

  final CheckNotificationPermissionUseCase _checkNotificationPermissionUseCase;
  final RequestNotificationPermissionUseCase
  _requestNotificationPermissionUseCase;
  final OpenNotificationSettingsUseCase _openNotificationSettingsUseCase;
  final CheckExactAlarmPermissionUseCase _checkExactAlarmPermissionUseCase;
  final RequestExactAlarmPermissionUseCase _requestExactAlarmPermissionUseCase;

  Future<void> checkPermissionStatus() async {
    final isGranted = await _checkNotificationPermissionUseCase();
    final canScheduleExactAlarms = await _checkExactAlarmPermissionUseCase();
    if (isClosed) return;

    if (isGranted) {
      emit(
        state.copyWith(
          isGranted: true,
          isLoading: false,
          canScheduleExactAlarms: canScheduleExactAlarms,
        ),
      );
      return;
    }

    // see if asking again would be pointless
    final result = await _requestNotificationPermissionUseCase.check();
    if (isClosed) return;

    emit(
      state.copyWith(
        isPermanentlyDenied:
            result == NotificationPermissionResult.permanentlyDenied,
        isLoading: false,
        canScheduleExactAlarms: canScheduleExactAlarms,
      ),
    );
  }

  Future<void> requestExactAlarmsPermission() async {
    await _requestExactAlarmPermissionUseCase();
  }

  Future<void> requestPermission() async {
    final result = await _requestNotificationPermissionUseCase();
    if (isClosed) return;

    switch (result) {
      case NotificationPermissionResult.granted:
        // re-read so the page knows whether to show the exact-alarm step
        final canScheduleExactAlarms =
            await _checkExactAlarmPermissionUseCase();
        if (isClosed) return;
        emit(
          state.copyWith(
            isGranted: true,
            canScheduleExactAlarms: canScheduleExactAlarms,
          ),
        );
      case NotificationPermissionResult.permanentlyDenied:
        emit(state.copyWith(isPermanentlyDenied: true));
      case NotificationPermissionResult.denied:
        break;
    }
  }

  Future<void> openSettings() async {
    await _openNotificationSettingsUseCase();
  }
}
