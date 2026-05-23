import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_period_sub_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class CreatePeriodSubGoalUsecase
    implements UseCase<Goal, CreatePeriodSubGoalDto> {
  CreatePeriodSubGoalUsecase(
    this._goalRepository,
    this._timePeriodRepository,
    this._reconcileRetrospectionNotifications,
  );

  final GoalRepository _goalRepository;
  final TimePeriodRepository _timePeriodRepository;
  final ReconcileRetrospectionNotificationsUseCase
  _reconcileRetrospectionNotifications;

  @override
  Future<Result<Goal>> call(CreatePeriodSubGoalDto dto) async {
    LoggerService.logDebug(
      'CreatePeriodSubGoalUsecase: creating sub-goal '
      'parent=${dto.parentGoalId} periodType=${dto.periodType.name}',
    );
    try {
      final normalizedStart = dto.periodStart.getStartOfTimePeriod(
        dto.periodType,
      );

      final timePeriodResult = await _timePeriodRepository
          .handleTimePeriodInitialization(
            timePeriodType: dto.periodType,
            timePeriodValue: normalizedStart,
          );
      if (timePeriodResult is Failure) {
        return const Failure('Failed to initialize time period');
      }
      final timePeriod = timePeriodResult.getValue()!;

      final deadline = normalizedStart.getEndOfTimePeriod(dto.periodType);

      final subGoal = Goal.subGoal(
        parentGoalId: dto.parentGoalId,
        timePeriod: timePeriod,
        started: normalizedStart,
        deadline: deadline,
        name: _defaultName(dto.periodType, normalizedStart),
        isContainer: dto.periodType == TimePeriodType.day,
      );

      final result = await _goalRepository.create(subGoal);
      if (result is Failure) {
        return const Failure('Failed to create sub-goal');
      }

      unawaited(
        _reconcileRetrospectionNotifications(),
      );

      return Success(result.getValue()!);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create period sub-goal';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  String _defaultName(TimePeriodType periodType, DateTime periodStart) {
    return switch (periodType) {
      TimePeriodType.year => '${periodStart.year}',
      TimePeriodType.month =>
        '${periodStart.getMonthName()} ${periodStart.year}',
      TimePeriodType.week =>
        'Week ${periodStart.getWeekNumber()} of ${periodStart.year}',
      TimePeriodType.day => periodStart.getDayName(),
    };
  }
}
