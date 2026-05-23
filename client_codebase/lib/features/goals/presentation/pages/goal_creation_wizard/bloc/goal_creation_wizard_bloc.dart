import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/goals/domain/models/milestone_slot.dart';
import 'package:scope/features/goals/domain/services/goal_facade.dart';
import 'package:scope/features/goals/domain/services/goal_milestone_service.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_wizard_submission_dto.dart';
import 'package:scope/features/notification/domain/usecases/notification_permission_result.dart';
import 'package:scope/features/notification/domain/usecases/request_notification_permission_usecase.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

part 'goal_creation_wizard_bloc.freezed.dart';
part 'goal_creation_wizard_bloc_event.dart';
part 'goal_creation_wizard_bloc_state.dart';

class GoalCreationWizardBloc
    extends Bloc<GoalCreationWizardEvent, GoalCreationWizardState> {
  GoalCreationWizardBloc(
    this._goalFacade,
    this._requestNotificationPermission,
  ) : super(
        GoalCreationWizardState(
          reflectionReminderMinuteOfDay: generateRandomReminderMinuteOfDay(),
        ),
      ) {
    on<GoalCreationWizardEvent>(_onEvent);
  }

  final GoalFacade _goalFacade;
  final RequestNotificationPermissionUseCase _requestNotificationPermission;

  Future<void> _onEvent(
    GoalCreationWizardEvent event,
    Emitter<GoalCreationWizardState> emit,
  ) async {
    await event.map(
      nextPage: (_) async => _onNextPage(emit),
      previousPage: (_) async => _onPreviousPage(emit),
      updateGoalIdea: (e) async => emit(
        state.copyWith(goalName: e.name, goalDescription: e.description),
      ),
      updateMotivation: (e) async =>
          emit(state.copyWith(motivation: e.motivation)),
      updateDesiredOutcome: (e) async =>
          emit(state.copyWith(desiredOutcome: e.desiredOutcome)),
      updateTimeHorizon: (e) async => _onUpdateTimeHorizon(
        e.durationCount,
        e.periodType,
        e.startDate,
        emit,
      ),
      updateMilestoneName: (e) async =>
          _onUpdateMilestoneName(e.index, e.name, emit),
      updateMilestoneDescription: (e) async =>
          _onUpdateMilestoneDescription(e.index, e.description, emit),
      removeMilestone: (e) async => _onRemoveMilestone(e.index, emit),
      restoreMilestone: (e) async => _onRestoreMilestone(e.index, emit),
      toggleWeeklyRetrospection: (e) async =>
          _onToggleRetrospection(e.enabled, isWeekly: true, emit: emit),
      toggleMonthlyRetrospection: (e) async =>
          _onToggleRetrospection(e.enabled, isWeekly: false, emit: emit),
      updateReminderTime: (e) async =>
          emit(state.copyWith(reflectionReminderMinuteOfDay: e.minuteOfDay)),
      clearNotificationDeniedModal: (_) async =>
          emit(state.copyWith(showNotificationDeniedModal: false)),
      submitGoal: (_) async => _onSubmitGoal(emit),
    );
  }

  void _onNextPage(Emitter<GoalCreationWizardState> emit) {
    if (state.currentPage >= state.totalPages - 1) {
      return;
    }
    emit(state.copyWith(currentPage: state.currentPage + 1));
  }

  void _onPreviousPage(Emitter<GoalCreationWizardState> emit) {
    if (state.currentPage <= 0) {
      return;
    }
    emit(state.copyWith(currentPage: state.currentPage - 1));
  }

  void _onUpdateTimeHorizon(
    int durationCount,
    TimePeriodType periodType,
    DateTime startDate,
    Emitter<GoalCreationWizardState> emit,
  ) {
    final deadline = GoalMilestoneService.computeDeadline(
      startDate,
      durationCount,
      periodType,
    );
    final milestones = GoalMilestoneService.generateMilestoneSlots(
      startDate,
      deadline,
      durationCount,
      periodType,
    );

    // Weekly time horizons never span a full month, so monthly
    // retrospection is meaningless - force it off.
    final monthlyEnabled =
        !(periodType == TimePeriodType.week) &&
        state.monthlyRetrospectionEnabled;

    emit(
      state.copyWith(
        durationCount: durationCount,
        periodType: periodType,
        startDate: startDate,
        deadline: deadline,
        milestoneSlots: milestones,
        milestonesGenerated: true,
        monthlyRetrospectionEnabled: monthlyEnabled,
      ),
    );
  }

  void _onUpdateMilestoneName(
    int index,
    String name,
    Emitter<GoalCreationWizardState> emit,
  ) {
    if (index < 0 || index >= state.milestoneSlots.length) {
      return;
    }
    final updated = List<MilestoneSlot>.from(state.milestoneSlots);
    updated[index] = updated[index].copyWith(customName: name);
    emit(state.copyWith(milestoneSlots: updated));
  }

  void _onUpdateMilestoneDescription(
    int index,
    String description,
    Emitter<GoalCreationWizardState> emit,
  ) {
    if (index < 0 || index >= state.milestoneSlots.length) {
      return;
    }
    final updated = List<MilestoneSlot>.from(state.milestoneSlots);
    updated[index] = updated[index].copyWith(description: description);
    emit(state.copyWith(milestoneSlots: updated));
  }

  void _onRemoveMilestone(
    int index,
    Emitter<GoalCreationWizardState> emit,
  ) {
    if (index < 0 || index >= state.milestoneSlots.length) {
      return;
    }
    // Prevent removing the last active milestone
    final activeCount = state.milestoneSlots
        .where((slot) => !slot.isRemoved)
        .length;
    if (activeCount <= 1) {
      return;
    }
    final updated = List<MilestoneSlot>.from(state.milestoneSlots);
    updated[index] = updated[index].copyWith(isRemoved: true);
    emit(state.copyWith(milestoneSlots: updated));
  }

  void _onRestoreMilestone(
    int index,
    Emitter<GoalCreationWizardState> emit,
  ) {
    if (index < 0 || index >= state.milestoneSlots.length) {
      return;
    }
    final updated = List<MilestoneSlot>.from(state.milestoneSlots);
    updated[index] = updated[index].copyWith(isRemoved: false);
    emit(state.copyWith(milestoneSlots: updated));
  }

  Future<void> _onToggleRetrospection(
    bool enabled, {
    required bool isWeekly,
    required Emitter<GoalCreationWizardState> emit,
  }) async {
    if (isWeekly) {
      emit(state.copyWith(weeklyRetrospectionEnabled: enabled));
    } else {
      emit(state.copyWith(monthlyRetrospectionEnabled: enabled));
    }

    // Request notification permission when enabling either toggle, but only
    // if the other toggle was also off (first activation).
    final otherEnabled = isWeekly
        ? state.monthlyRetrospectionEnabled
        : state.weeklyRetrospectionEnabled;
    if (enabled && !otherEnabled) {
      final result = await _requestNotificationPermission();
      if (result == NotificationPermissionResult.permanentlyDenied) {
        emit(state.copyWith(showNotificationDeniedModal: true));
      }
    }
  }

  Future<void> _onSubmitGoal(Emitter<GoalCreationWizardState> emit) async {
    if (state.startDate == null || state.deadline == null) {
      return;
    }

    emit(state.copyWith(status: GoalCreationWizardStatus.submitting));

    final activeSlots = state.milestoneSlots
        .where((slot) => !slot.isRemoved)
        .toList();

    final milestones = List.generate(activeSlots.length, (index) {
      final slot = activeSlots[index];
      final name = slot.customName.trim().isNotEmpty
          ? slot.customName.trim()
          : slot.defaultName;
      return MilestoneSubmissionDto(
        name: name,
        description: slot.description.trim(),
        periodType: slot.periodType,
        periodStart: slot.periodStart,
        sortOrder: index,
      );
    });

    final dto = GoalWizardSubmissionDto(
      goalName: state.goalName.trim(),
      goalDescription: state.goalDescription.trim(),
      motivation: state.motivation.trim().isNotEmpty
          ? state.motivation.trim()
          : null,
      desiredOutcome: state.desiredOutcome.trim().isNotEmpty
          ? state.desiredOutcome.trim()
          : null,
      periodType: state.periodType,
      durationCount: state.durationCount,
      startDate: state.startDate!,
      deadline: state.deadline!,
      milestones: milestones,
      weeklyRetrospectionEnabled: state.weeklyRetrospectionEnabled,
      monthlyRetrospectionEnabled: state.monthlyRetrospectionEnabled,
      reflectionReminderMinuteOfDay:
          state.weeklyRetrospectionEnabled || state.monthlyRetrospectionEnabled
          ? state.reflectionReminderMinuteOfDay
          : null,
    );

    final result = await _goalFacade.createGoalWithMilestonesUsecase(dto);

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            status: GoalCreationWizardStatus.success,
            createdGoalId: value,
          ),
        );
      case Failure():
        emit(state.copyWith(status: GoalCreationWizardStatus.error));
    }
  }
}
