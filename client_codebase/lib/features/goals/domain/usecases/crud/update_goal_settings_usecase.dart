import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_settings_update_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// reflection settings live on the root only, sub-goals never read or store them
@injectable
class UpdateGoalSettingsUsecase
    implements UseCase<void, GoalSettingsUpdateDto> {
  UpdateGoalSettingsUsecase(
    this._goalRepository,
    this._reconcileRetrospectionNotifications,
  );

  final GoalRepository _goalRepository;
  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;

  @override
  Future<Result<void>> call(GoalSettingsUpdateDto dto) async {
    LoggerService.logDebug(
      'UpdateGoalSettingsUsecase: updating settings goal=${dto.goal.id} '
      'weeklyRetrospection=${dto.weeklyRetrospectionEnabled} '
      'monthlyRetrospection=${dto.monthlyRetrospectionEnabled} '
      'reminderMinuteOfDay=${dto.reflectionReminderMinuteOfDay}',
    );
    try {
      final goal = dto.goal;
      final hasAnyRetrospection =
          dto.weeklyRetrospectionEnabled || dto.monthlyRetrospectionEnabled;
      final reminderMinuteOfDay = hasAnyRetrospection
          ? dto.reflectionReminderMinuteOfDay
          : null;

      final updatedGoal = goal.copyWith(
        motivation: dto.motivation.trim().isEmpty
            ? null
            : dto.motivation.trim(),
        desiredOutcome: dto.desiredOutcome.trim().isEmpty
            ? null
            : dto.desiredOutcome.trim(),
        weeklyRetrospectionEnabled: dto.weeklyRetrospectionEnabled,
        monthlyRetrospectionEnabled: dto.monthlyRetrospectionEnabled,
        reflectionReminderMinuteOfDay: reminderMinuteOfDay,
      );

      final result = await _goalRepository.update(updatedGoal);
      if (result is Failure) {
        return const Failure('Failed to update goal settings');
      }

      unawaited(_reconcileRetrospectionNotifications());

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update goal settings';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
