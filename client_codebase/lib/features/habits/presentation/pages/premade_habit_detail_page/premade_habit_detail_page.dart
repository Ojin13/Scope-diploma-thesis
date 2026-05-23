import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/date_namer_service.dart';
import 'package:scope/app/services/date_picker_service.dart';
import 'package:scope/app/services/time_picker_service.dart';
import 'package:scope/app/ui/modals/notification_permission_denied_modal.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_modification_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/habits/presentation/modals/delete_habit_modal.dart';
import 'package:scope/features/habits/presentation/modals/reset_habit_modals.dart';
import 'package:scope/features/habits/presentation/modals/unlink_premade_habit_modal.dart';
import 'package:scope/features/habits/presentation/pages/habit_repetition_page/habit_repetition_setup_page.dart';
import 'package:scope/features/habits/presentation/pages/premade_habit_detail_page/bloc/premade_habit_detail_bloc.dart';
import 'package:scope/features/habits/presentation/services/habit_slot_guard.dart';
import 'package:scope/features/habits/presentation/widgets/habit_banner_image.dart';
import 'package:scope/features/habits/presentation/widgets/habit_slot_limit_banner.dart';
import 'package:scope/features/habits/presentation/widgets/habit_stats_section.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/habit_unit_selector.dart';
import 'package:scope/features/notification/domain/usecases/notification_permission_result.dart';
import 'package:scope/features/notification/domain/usecases/request_notification_permission_usecase.dart';
import 'package:scope/features/profile/presentation/widgets/author_attribution.dart';
import 'package:scope/features/soldiers/presentation/widgets/demon_hero_image.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/reminder_utils.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class PremadeHabitDetailPage extends StatefulWidget {
  const PremadeHabitDetailPage({
    required this.premadeHabitId,
    required this.isFromCache,
    this.linkToGoalId,
    super.key,
  });

  final String premadeHabitId;
  final bool isFromCache;

  // auto-connects the new habit to this goal
  final String? linkToGoalId;

  @override
  State<PremadeHabitDetailPage> createState() => _PremadeHabitDetailPageState();
}

class _PremadeHabitDetailPageState extends State<PremadeHabitDetailPage> {
  late final FormGroup _form;

  final String amountFieldKey = 'amount_field';
  final String unitFieldKey = 'unit_field';
  final String intervalFieldKey = 'interval_field';
  final String repetitionIntervalTypeFieldKey =
      'repetition_interval_type_field';
  final String repetitionDaysFieldKey = 'repetition_days_field';
  final String startDateFieldKey = 'start_date_field';
  final String hasEndDateFieldKey = 'has_end_date_field';
  final String endDateFieldKey = 'end_date_field';
  final String hasReminderFieldKey = 'has_reminder_field';
  final String reminderMinuteOfDayFieldKey = 'reminder_minute_of_day_field';

  String? _currentUserId;

  @override
  void initState() {
    super.initState();
    // At this point we have no data, so we initialize with default values
    // and later populate with real data when loaded
    _form = FormGroup({
      amountFieldKey: FormControl<int>(
        value: 1,
        validators: [Validators.required, Validators.min(1)],
      ),
      unitFieldKey: FormControl<HabitUnit>(validators: [Validators.required]),
      intervalFieldKey: FormControl<GoalIntervalType>(
        value: GoalIntervalType.perDay,
        validators: [Validators.required],
      ),
      repetitionIntervalTypeFieldKey: FormControl<ShowHabitIntervalType>(
        value: ShowHabitIntervalType.daily,
        validators: [Validators.required],
      ),
      repetitionDaysFieldKey: FormControl<List<int>>(
        value: [1, 2, 3, 4, 5, 6, 7],
        validators: [Validators.required, Validators.minLength(0)],
      ),
      startDateFieldKey: FormControl<DateTime>(
        value: MockableDate.localNow().getStartOfDay(),
        validators: [Validators.required],
      ),
      hasEndDateFieldKey: FormControl<bool>(
        value: false,
        validators: [Validators.required],
      ),
      endDateFieldKey: FormControl<DateTime?>(),
      hasReminderFieldKey: FormControl<bool>(value: false),
      reminderMinuteOfDayFieldKey: FormControl<int>(
        value: generateRandomReminderMinuteOfDay(),
      ),
    });

    // Get current user ID for author check
    _currentUserId = getIt<AuthRepository>().getCurrentUserId().getValue();
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (blocContext) => getIt<PremadeHabitDetailBloc>()
        ..add(
          PremadeHabitDetailBlocEvent.loadPremadeHabit(
            widget.premadeHabitId,
            isFromCache: widget.isFromCache,
          ),
        )
        ..add(
          PremadeHabitDetailBlocEvent.goalSettingsUpdate(
            GoalSettingsUpdateDto(
              goalValue: _form.control(amountFieldKey).value as int,
              perIntervalType:
                  _form.control(intervalFieldKey).value as GoalIntervalType,
              showHabitIntervalType:
                  _form.control(repetitionIntervalTypeFieldKey).value
                      as ShowHabitIntervalType,
              selectedDays:
                  _form.control(repetitionDaysFieldKey).value as List<int>,
              selectedUnit: _form.control(unitFieldKey).value as HabitUnit?,
            ),
          ),
        ),

      child: MultiBlocListener(
        listeners: [
          BlocListener<PremadeHabitDetailBloc, PremadeHabitDetailBlocState>(
            listenWhen: (previous, current) =>
                previous.status != current.status ||
                previous.premadeHabit != current.premadeHabit,
            listener: (context, state) {
              // Initialize/refresh form values when data is loaded or
              // when the premade habit data changes (e.g. after updating
              // the published version)
              if (state.status == PremadeHabitDetailBlocStatus.loaded &&
                  state.premadeHabit != null) {
                _initializeFormValues(
                  state.premadeHabit!,
                  state.existingHabit,
                );
                _updateProjections(context);
              }
            },
          ),
          BlocListener<PremadeHabitDetailBloc, PremadeHabitDetailBlocState>(
            listenWhen: (previous, current) =>
                previous.createdHabitId != current.createdHabitId &&
                current.createdHabitId != null,
            listener: (context, state) {
              HabitDetailRoute(
                habitId: state.createdHabitId!,
              ).pushReplacement(context);
            },
          ),
          BlocListener<PremadeHabitDetailBloc, PremadeHabitDetailBlocState>(
            listenWhen: (previous, current) =>
                previous.unlinkedHabitId != current.unlinkedHabitId &&
                current.unlinkedHabitId != null,
            listener: (context, state) {
              // Navigate to the habit's own edit page now that it's unlinked
              HabitDetailRoute(
                habitId: state.unlinkedHabitId!,
              ).pushReplacement(context);
            },
          ),
          BlocListener<HabitBloc, HabitBlocState>(
            listenWhen: (previous, current) =>
                previous.lastCreatedHabitId != current.lastCreatedHabitId &&
                current.lastCreatedHabitId != null,
            listener: (context, state) {
              final habitId = state.lastCreatedHabitId!;
              context.read<HabitBloc>().add(
                const HabitBlocEvent.clearLastCreatedHabitId(),
              );
              HabitDetailRoute(habitId: habitId).pushReplacement(context);
            },
          ),
        ],
        child: BlocBuilder<PremadeHabitDetailBloc, PremadeHabitDetailBlocState>(
          builder: (context, state) {
            final isSystemBadHabit =
                state.premadeHabit != null &&
                state.premadeHabit!.isBadHabit &&
                state.premadeHabit!.author == null;

            return PageRoot(
              transparentAppBar: !isSystemBadHabit,
              useCustomBackArrow: true,
              includePadding: false,
              title: isSystemBadHabit ? 'Bad habit details' : '',
              smallAppBarSubTitle: 'Your inner demons',
              smallAppBar: true,
              body: _buildPageBlocStateTree(state, context),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPageBlocStateTree(
    PremadeHabitDetailBlocState state,
    BuildContext context,
  ) {
    switch (state.status) {
      case PremadeHabitDetailBlocStatus.initial:
      case PremadeHabitDetailBlocStatus.loading:
        return _buildLoadingBody();
      case PremadeHabitDetailBlocStatus.error:
        return _buildErrorBody(context);
      case PremadeHabitDetailBlocStatus.loaded:
        return _buildPremadeHabitDetailPage(
          state.premadeHabit!,
          state.existingHabit,
          context,
        );
    }
  }

  void _initializeFormValues(PremadeHabit premadeHabit, Habit? existingHabit) {
    // Adjust validators for bad habits (completion goal is 0, not >= 1)
    if (premadeHabit.isBadHabit) {
      _form.control(amountFieldKey).setValidators([
        Validators.required,
        Validators.min(0),
      ]);
    }

    // Pre-fill form with values from existing habit
    if (existingHabit != null) {
      final currentInterval = existingHabit.getCurrentInterval();

      _form.control(amountFieldKey).value =
          currentInterval?.completionGoal.toInt() ?? 1;
      _form.control(unitFieldKey).value = existingHabit.habitUnit;
      _form.control(intervalFieldKey).value =
          currentInterval?.goalIntervalType ?? GoalIntervalType.perDay;
      _form.control(repetitionIntervalTypeFieldKey).value =
          currentInterval?.showHabitIntervalType ?? ShowHabitIntervalType.daily;
      _form.control(repetitionDaysFieldKey).value =
          currentInterval?.showHabitOnDays
              .split(',')
              .map(int.tryParse)
              .whereType<int>()
              .toList() ??
          [1, 2, 3, 4, 5, 6, 7];
      _form.control(startDateFieldKey).value =
          currentInterval?.startDate ?? MockableDate.localNow().getStartOfDay();

      // Initialize reminder fields from existing habit
      final hasReminder = existingHabit.reminderMinuteOfDay != null;
      _form.control(hasReminderFieldKey).value = hasReminder;
      if (hasReminder) {
        _form.control(reminderMinuteOfDayFieldKey).value =
            existingHabit.reminderMinuteOfDay;
      }
    } else {
      // Initialize from premade habit
      final firstInterval = premadeHabit.habitIntervals.isNotEmpty
          ? premadeHabit.habitIntervals.first
          : null;

      _form.control(amountFieldKey).value =
          firstInterval?.completionGoal.toInt() ?? 1;
      _form.control(unitFieldKey).value = premadeHabit.habitUnit;
      _form.control(intervalFieldKey).value =
          firstInterval?.goalIntervalType ?? GoalIntervalType.perDay;
      _form.control(repetitionIntervalTypeFieldKey).value =
          firstInterval?.showHabitIntervalType ?? ShowHabitIntervalType.daily;
      _form.control(repetitionDaysFieldKey).value =
          firstInterval?.showHabitOnDays
              .split(',')
              .map(int.tryParse)
              .whereType<int>()
              .toList() ??
          [1, 2, 3, 4, 5, 6, 7];
    }
  }

  Widget _buildPremadeHabitDetailPage(
    PremadeHabit premadeHabit,
    Habit? existingHabit,
    BuildContext context,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImageSection(premadeHabit),
          const SizedBox(height: AppSpacing.md),

          if (existingHabit == null)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: HabitSlotLimitBanner(),
            ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: ReactiveForm(
              formGroup: _form,
              child:
                  BlocBuilder<
                    PremadeHabitDetailBloc,
                    PremadeHabitDetailBlocState
                  >(
                    builder: (context, state) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTopSection(premadeHabit, existingHabit),

                          if (!premadeHabit.isBadHabit) ...[
                            const SizedBox(height: AppSpacing.lg),
                            _buildGoalSettingSection(premadeHabit, context),
                          ],

                          const SizedBox(height: AppSpacing.lg),
                          _buildStatsSection(premadeHabit, context),
                          if (_hasAnyProjections(state)) ...[
                            const SizedBox(height: AppSpacing.lg),
                            ReactiveValueListenableBuilder<HabitUnit>(
                              formControlName: unitFieldKey,
                              builder: (context, unitControl, child) {
                                final unit =
                                    unitControl.value ?? premadeHabit.habitUnit;
                                return _buildProjectionSection(
                                  state,
                                  unit,
                                );
                              },
                            ),
                          ],
                          const SizedBox(height: AppSpacing.lg),
                          _buildAdvancedSection(
                            context,
                            existingHabit,
                            premadeHabit,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          _buildSubmitButton(existingHabit, context),
                        ],
                      );
                    },
                  ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  Widget _buildDangerZone(BuildContext context, Habit existingHabit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Danger zone',
          boldText: true,
          colorType: AppColorType.error,
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Flexible(
              child: AppButton.largeDelete(
                boldText: false,
                fullWidth: true,
                icon: Icons.delete_rounded,
                text: 'Delete habit ',
                onPressed: () {
                  final bloc = context.read<PremadeHabitDetailBloc>();
                  DeleteHabitModal.showDeleteHabitConfirmationDialog(
                    context,
                    existingHabit,
                    () {
                      bloc.add(
                        PremadeHabitDetailBlocEvent.deleteHabit(existingHabit),
                      );
                      context.pop();
                    },
                  );
                },
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Flexible(
              child: AppButton.largePrimary(
                fullWidth: true,
                boldText: false,
                backgroundColor: AppColorType.container,
                textColor: AppColorType.textLight,
                icon: Icons.restore_rounded,
                iconColor: AppColorType.textLight,
                text: 'Reset habit',
                onPressed: () {
                  final bloc = context.read<PremadeHabitDetailBloc>();
                  ResetHabitModal.showResetHabitConfirmationDialog(
                    context,
                    existingHabit,
                    () {
                      bloc.add(
                        PremadeHabitDetailBlocEvent.resetHabit(existingHabit),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }

  Widget _buildSubmitButton(Habit? existingHabit, BuildContext blocContext) {
    return AppButton.largePrimary(
      text: existingHabit != null ? 'Update habit' : 'Add this habit',
      fullWidth: true,
      tallButton: true,
      disabled: !_form.valid,
      icon: existingHabit != null ? Icons.check_rounded : Icons.add_rounded,
      onPressed: () {
        _submitForm(blocContext);
      },
    );
  }

  void _submitForm(BuildContext blocContext) {
    _form.markAllAsTouched();

    if (!_form.valid) {
      return;
    }

    final premadeHabitState = blocContext.read<PremadeHabitDetailBloc>().state;
    if (premadeHabitState.premadeHabit == null) {
      return;
    }

    final premadeHabit = premadeHabitState.premadeHabit!;
    final existingHabit = premadeHabitState.existingHabit;

    if (existingHabit != null) {
      // Update existing habit
      final updateDto = _constructUpdateHabitDto(existingHabit);
      blocContext.read<HabitBloc>().add(HabitBlocEvent.updateHabit(updateDto));
      blocContext.pop();
      return;
    }

    if (!checkHabitSlotAndShowModal(blocContext)) {
      return;
    }

    if (widget.isFromCache) {
      // Create new habit from cached custom premade habit
      // This requires preparing the cached data first (saving to local DB)
      final cacheDto = _constructCacheHabitDto(premadeHabit);
      blocContext.read<PremadeHabitDetailBloc>().add(
        PremadeHabitDetailBlocEvent.createHabitFromCache(cacheDto),
      );
    } else {
      // Create new habit from local premade habit
      final creationDto = _constructNewHabitDto(premadeHabit);
      blocContext.read<HabitBloc>().add(
        HabitBlocEvent.createHabit(creationDto),
      );
    }
    // Navigation handled by BlocListeners on HabitBloc/PremadeHabitDetailBloc
  }

  HabitModificationDto _constructUpdateHabitDto(Habit existingHabit) {
    final currentInterval = existingHabit.getCurrentInterval()!;
    final isBadHabit = existingHabit.isBadHabit;

    // For bad habits, use fixed defaults instead of form values
    final goalIntervalType = isBadHabit
        ? GoalIntervalType.perDay
        : _form.control(intervalFieldKey).value as GoalIntervalType;
    final showHabitIntervalType = isBadHabit
        ? ShowHabitIntervalType.daily
        : _form.control(repetitionIntervalTypeFieldKey).value
              as ShowHabitIntervalType;
    final repetitionDays = isBadHabit
        ? [1, 2, 3, 4, 5, 6, 7]
        : (_form.control(repetitionDaysFieldKey).value as List<int>? ?? []);
    final showHabitOnDays = repetitionDays
        .map((day) => day.toString())
        .join(',');
    final completionGoal = isBadHabit
        ? 0.0
        : (_form.control(amountFieldKey).value as int).toDouble();
    final unit = _form.control(unitFieldKey).value as HabitUnit;

    return HabitModificationDto(
      originalHabit: existingHabit,
      fromNowOn: false,
      goalIntervalType: goalIntervalType != currentInterval.goalIntervalType
          ? goalIntervalType
          : null,
      showHabitIntervalType:
          showHabitIntervalType != currentInterval.showHabitIntervalType
          ? showHabitIntervalType
          : null,
      showHabitOnDays: showHabitOnDays != currentInterval.showHabitOnDays
          ? showHabitOnDays
          : null,
      completionGoal: completionGoal != currentInterval.completionGoal
          ? completionGoal
          : null,
      habitUnitChoice: unit.id != existingHabit.habitUnit.id
          ? ExistingHabitUnit(unit)
          : null,
      goalUnitChoice: unit.id != existingHabit.habitUnit.id
          ? ExistingHabitUnit(unit)
          : null,
      reminderMinuteOfDay: _getReminderMinuteOfDay(),
      clearReminder:
          _form.control(hasReminderFieldKey).value == false &&
          existingHabit.reminderMinuteOfDay != null,
    );
  }

  HabitCreationDto _constructNewHabitDto(PremadeHabit premadeHabit) {
    final unit = _form.control(unitFieldKey).value as HabitUnit;
    final isBadHabit = premadeHabit.isBadHabit;

    // For bad habits, use fixed defaults: goal=0, interval=daily,
    // repetition=daily with all days
    final goalIntervalType = isBadHabit
        ? GoalIntervalType.perDay
        : _form.control(intervalFieldKey).value as GoalIntervalType;
    final showHabitIntervalType = isBadHabit
        ? ShowHabitIntervalType.daily
        : _form.control(repetitionIntervalTypeFieldKey).value
              as ShowHabitIntervalType;
    final repetitionDays = isBadHabit
        ? [1, 2, 3, 4, 5, 6, 7]
        : (_form.control(repetitionDaysFieldKey).value as List<int>? ?? []);
    final completionGoal = isBadHabit
        ? 0.0
        : (_form.control(amountFieldKey).value as int).toDouble();

    return HabitCreationDto(
      name: premadeHabit.name,
      description: premadeHabit.description,
      isBadHabit: isBadHabit,
      goalIntervalType: goalIntervalType,
      showHabitIntervalType: showHabitIntervalType,
      showHabitOnDays: repetitionDays.map((day) => day.toString()).join(','),
      completionGoal: completionGoal,
      habitUnitChoice: ExistingHabitUnit(unit),
      goalUnitChoice: ExistingHabitUnit(unit),
      iconCode: premadeHabit.habitIcon.name,
      premadeHabitId: premadeHabit.id,
      startDate: _form.control(startDateFieldKey).value as DateTime,
      endDate: _form.control(endDateFieldKey).value as DateTime?,
      category: premadeHabit.categoryType,
      statStrength: premadeHabit.statStrength,
      statIntelligence: premadeHabit.statIntelligence,
      statSocial: premadeHabit.statSocial,
      statVitality: premadeHabit.statVitality,
      statClarity: premadeHabit.statClarity,
      linkToGoalId: widget.linkToGoalId,
      reminderMinuteOfDay: _getReminderMinuteOfDay(),
    );
  }

  CreateHabitFromCacheDto _constructCacheHabitDto(PremadeHabit premadeHabit) {
    final isBadHabit = premadeHabit.isBadHabit;

    final goalIntervalType = isBadHabit
        ? GoalIntervalType.perDay
        : _form.control(intervalFieldKey).value as GoalIntervalType;
    final showHabitIntervalType = isBadHabit
        ? ShowHabitIntervalType.daily
        : _form.control(repetitionIntervalTypeFieldKey).value
              as ShowHabitIntervalType;
    final repetitionDays = isBadHabit
        ? [1, 2, 3, 4, 5, 6, 7]
        : (_form.control(repetitionDaysFieldKey).value as List<int>? ?? []);
    final completionGoal = isBadHabit
        ? 0.0
        : (_form.control(amountFieldKey).value as int).toDouble();

    return CreateHabitFromCacheDto(
      premadeHabitId: premadeHabit.id,
      name: premadeHabit.name,
      description: premadeHabit.description,
      isBadHabit: isBadHabit,
      goalIntervalType: goalIntervalType,
      showHabitIntervalType: showHabitIntervalType,
      showHabitOnDays: repetitionDays.map((day) => day.toString()).join(','),
      completionGoal: completionGoal,
      iconCode: premadeHabit.habitIcon.name,
      startDate: _form.control(startDateFieldKey).value as DateTime,
      endDate: _form.control(endDateFieldKey).value as DateTime?,
      categoryType: premadeHabit.categoryType,
      linkToGoalId: widget.linkToGoalId,
      reminderMinuteOfDay: _getReminderMinuteOfDay(),
    );
  }

  int? _getReminderMinuteOfDay() {
    final hasReminder =
        _form.control(hasReminderFieldKey).value as bool? ?? false;
    final isDaily =
        _form.control(intervalFieldKey).value == GoalIntervalType.perDay;
    if (hasReminder && isDaily) {
      return _form.control(reminderMinuteOfDayFieldKey).value as int? ?? 1200;
    }
    return null;
  }

  Widget _buildReminderTimePicker() {
    final minuteOfDay =
        _form.control(reminderMinuteOfDayFieldKey).value as int? ?? 1200;
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    final timeOfDay = TimeOfDay(hour: hour, minute: minute);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Padding(
            padding: const EdgeInsets.only(left: AppSpacing.sm),
            child: AppText.body('Reminder time', boldText: true),
          ),
        ),
        Flexible(
          child: AppButton.fakeInput(
            text: timeOfDay.format(context),
            onPressed: () async {
              final result = await TimePickerService.pickTime(
                context,
                initialMinuteOfDay: minuteOfDay,
              );
              if (result != null) {
                setState(() {
                  _form.control(reminderMinuteOfDayFieldKey).value = result;
                });
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAdvancedSection(
    BuildContext context,
    Habit? existingHabit,
    PremadeHabit premadeHabit,
  ) {
    final isAuthor =
        _currentUserId != null &&
        premadeHabit.author != null &&
        premadeHabit.author!.id == _currentUserId;

    return AppDropdown(
      dropdownTitle: 'Advanced',
      titleColor: AppColorType.textDark,
      arrowColor: AppColorType.textDark,
      initiallyExpanded: false,
      children: [
        ReactiveValueListenableBuilder<bool>(
          formControlName: hasEndDateFieldKey,
          builder: (context, hasEndDateControl, child) {
            final hasEndDate = hasEndDateControl.value ?? false;
            return AppContainerDivided(
              items: [
                if (!premadeHabit.isBadHabit) ...[
                  ReactiveValueListenableBuilder<ShowHabitIntervalType?>(
                    formControlName: repetitionIntervalTypeFieldKey,
                    builder: (context, control, child) {
                      final intervalType = control.value;
                      return Align(
                        child: AppButton.fakeInput(
                          text: intervalType != null
                              ? DateNamerService.constructSelectedIntervalText(
                                  intervalType,
                                  _form.control(repetitionDaysFieldKey).value
                                          as List<int>? ??
                                      [],
                                )
                              : 'Select interval',
                          onPressed: () async {
                            final result = await HabitRepetitionSetupRoute(
                              intervalType:
                                  intervalType ?? ShowHabitIntervalType.daily,
                              selectedDays:
                                  _form.control(repetitionDaysFieldKey).value
                                      as List<int>? ??
                                  [],
                            ).push<HabitRepetitionResult>(context);

                            if (result == null) {
                              return;
                            }

                            _form
                                    .control(repetitionIntervalTypeFieldKey)
                                    .value =
                                result.intervalType;

                            _form.control(repetitionDaysFieldKey).value =
                                result.selectedDays;

                            // Recalculate projections with new repetition settings
                            if (context.mounted) {
                              _updateProjections(context);
                            }
                          },
                        ),
                      );
                    },
                  ),
                ],

                if (existingHabit == null) ...[
                  ReactiveValueListenableBuilder<DateTime?>(
                    formControlName: startDateFieldKey,
                    builder: (context, control, child) {
                      final startDate = control.value;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: AppSpacing.sm,
                              ),
                              child: AppText.body('Start date', boldText: true),
                            ),
                          ),

                          Flexible(
                            child: AppButton.fakeInput(
                              text: startDate != null
                                  ? startDate.toReadableNumberDate()
                                  : 'Select date',
                              onPressed: () async {
                                final date = await DatePickerService.selectDate(
                                  context,
                                  helpText: 'Select start date',
                                  initialDate:
                                      startDate ?? MockableDate.localNow(),
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime(2100),
                                );
                                if (date != null) {
                                  _form.control(startDateFieldKey).value = date;
                                }
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: AppSpacing.sm),
                        child: AppText.body('Has end date', boldText: true),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    ReactiveAppSwitch(formControlName: hasEndDateFieldKey),
                  ],
                ),
                if (hasEndDate)
                  ReactiveValueListenableBuilder<DateTime?>(
                    formControlName: endDateFieldKey,
                    builder: (context, control, child) {
                      final endDate = control.value;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: AppSpacing.sm,
                              ),
                              child: AppText.body('End date', boldText: true),
                            ),
                          ),
                          Flexible(
                            child: AppButton.fakeInput(
                              text: endDate != null
                                  ? endDate.toReadableNumberDate()
                                  : 'Select date',
                              onPressed: () async {
                                final date = await DatePickerService.selectDate(
                                  context,
                                  helpText: 'Select end date',
                                  initialDate:
                                      endDate ?? MockableDate.localNow(),
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime(2100),
                                );
                                if (date != null) {
                                  _form.control(endDateFieldKey).value = date;
                                }
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                // Reminder section (only for daily habits)
                ...switch (_form.control(intervalFieldKey).value
                    as GoalIntervalType?) {
                  GoalIntervalType.perDay => [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: AppSpacing.sm),
                            child: AppText.body(
                              'Habit reminder',
                              boldText: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        AppSwitch(
                          value:
                              _form.control(hasReminderFieldKey).value
                                  as bool? ??
                              false,
                          onChanged: (value) async {
                            if (value) {
                              final result =
                                  await getIt<
                                    RequestNotificationPermissionUseCase
                                  >()();
                              switch (result) {
                                case NotificationPermissionResult.granted:
                                  setState(() {
                                    _form.control(hasReminderFieldKey).value =
                                        true;
                                  });
                                case NotificationPermissionResult
                                    .permanentlyDenied:
                                  await NotificationPermissionDeniedModal.show();
                                case NotificationPermissionResult.denied:
                                  break;
                              }
                            } else {
                              setState(() {
                                _form.control(hasReminderFieldKey).value =
                                    false;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    if (_form.control(hasReminderFieldKey).value as bool? ??
                        false)
                      _buildReminderTimePicker(),
                  ],
                  _ => <Widget>[],
                },

                if (isAuthor) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: AppSpacing.sm),
                          child: Row(
                            children: [
                              Flexible(
                                child: AppText.body(
                                  'Published version',
                                  boldText: true,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Flexible(
                        child: AppButton.largePrimary(
                          text: 'Manage',
                          icon: Icons.public_rounded,
                          onPressed: () {
                            ModifyHabitRoute(
                              premadeHabitIdToUpdate: premadeHabit.id,
                            ).push<void>(context);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            );
          },
        ),

        if (existingHabit != null) ...[
          const SizedBox(height: AppSpacing.lg),
          _buildDangerZone(context, existingHabit),
        ],

        // Show unlink option for custom published habits with existing habit
        if (existingHabit != null &&
            premadeHabit.author != null &&
            !existingHabit.isPublished) ...[
          const SizedBox(height: AppSpacing.lg),
          _buildUnlinkSection(context, existingHabit, premadeHabit),
        ],
      ],
    );
  }

  Widget _buildUnlinkSection(
    BuildContext context,
    Habit existingHabit,
    PremadeHabit premadeHabit,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Unlink from Premade Habit',
          boldText: true,
          colorType: AppColorType.textDark,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton.largePrimary(
          boldText: false,
          fullWidth: true,
          icon: Icons.link_off_rounded,
          text: 'Unlink habit',
          backgroundColor: AppColorType.container,
          textColor: AppColorType.textLight,
          iconColor: AppColorType.textLight,
          tallButton: true,
          onPressed: () {
            final bloc = context.read<PremadeHabitDetailBloc>();
            UnlinkPremadeHabitModal.show(context).then((confirmed) {
              if (confirmed && context.mounted) {
                bloc.add(
                  PremadeHabitDetailBlocEvent.unlinkPremadeHabit(existingHabit),
                );
              }
            });
          },
        ),
      ],
    );
  }

  bool _hasAnyProjections(PremadeHabitDetailBlocState state) {
    return state.projectionDescriptionPerMonth.isNotEmpty ||
        state.projectionDescriptionPerSixMonths.isNotEmpty ||
        state.projectionDescriptionPerYear.isNotEmpty ||
        state.projectionDescriptionPerFiveYears.isNotEmpty ||
        state.projectionDescriptionPerTenYears.isNotEmpty;
  }

  Widget _buildProjectionSection(
    PremadeHabitDetailBlocState state,
    HabitUnit unit,
  ) {
    final projectionItems = <Widget>[];

    if (state.projectionDescriptionPerMonth.isNotEmpty) {
      projectionItems.add(
        _buildProjectionItem(
          heading: 'In 1 month',
          completionCount: state.projectedNumberOfCompletionsPerMonth,
          description: state.projectionDescriptionPerMonth,
          unit: unit,
        ),
      );
    }

    if (state.projectionDescriptionPerSixMonths.isNotEmpty) {
      projectionItems.add(
        _buildProjectionItem(
          heading: 'In 6 months',
          completionCount: state.projectedNumberOfCompletionsPerSixMonths,
          description: state.projectionDescriptionPerSixMonths,
          unit: unit,
        ),
      );
    }

    if (state.projectionDescriptionPerYear.isNotEmpty) {
      projectionItems.add(
        _buildProjectionItem(
          heading: 'In 1 year',
          completionCount: state.projectedNumberOfCompletionsPerYear,
          description: state.projectionDescriptionPerYear,
          unit: unit,
        ),
      );
    }

    if (state.projectionDescriptionPerFiveYears.isNotEmpty) {
      projectionItems.add(
        _buildProjectionItem(
          heading: 'In 5 years',
          completionCount: state.projectedNumberOfCompletionsPerFiveYears,
          description: state.projectionDescriptionPerFiveYears,
          unit: unit,
        ),
      );
    }

    if (state.projectionDescriptionPerTenYears.isNotEmpty) {
      projectionItems.add(
        _buildProjectionItem(
          heading: 'In 10 years',
          completionCount: state.projectedNumberOfCompletionsPerTenYears,
          description: state.projectionDescriptionPerTenYears,
          unit: unit,
        ),
      );
    }

    final cadenceText = _buildCadenceText();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body('What can you expect?', boldText: true, bigBody: true),
        if (cadenceText != null) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.body(cadenceText, colorType: AppColorType.textLight),
        ],
        const SizedBox(height: AppSpacing.md),
        for (int index = 0; index < projectionItems.length; index++) ...[
          projectionItems[index],
          if (index < projectionItems.length - 1)
            const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }

  String? _buildCadenceText() {
    final showIntervalType =
        _form.control(repetitionIntervalTypeFieldKey).value
            as ShowHabitIntervalType?;
    final selectedDays =
        _form.control(repetitionDaysFieldKey).value as List<int>?;

    if (showIntervalType == null || selectedDays == null) {
      return null;
    }

    final dayCount = selectedDays.isEmpty
        ? (showIntervalType == ShowHabitIntervalType.daily ? 7 : 30)
        : selectedDays.length;

    final dayWord = dayCount == 1 ? 'day' : 'days';
    switch (showIntervalType) {
      case ShowHabitIntervalType.daily:
        return 'With $dayCount $dayWord a week:';
      case ShowHabitIntervalType.monthly:
        return 'With $dayCount $dayWord a month:';
    }
  }

  Widget _buildProjectionItem({
    required String heading,
    required double completionCount,
    required String description,
    required HabitUnit unit,
  }) {
    final isVeryLarge = completionCount > 100000000;
    final formattedAmount = isVeryLarge
        ? 'Very large number'
        : completionCount.roundToDouble().toDisplayStringWithUnit(
            unit.name,
            showUnit: true,
            unitId: unit.id,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.calendar_today_rounded,
              size: AppSpacing.mdx,
            ),
            const SizedBox(width: AppSpacing.sm),
            AppText.body(
              heading,
              boldText: true,
              colorType: AppColorType.primary,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        AppText.body(
          'Number of completions: $formattedAmount',
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppText.body(description, colorType: AppColorType.textDark),
      ],
    );
  }

  Widget _buildGoalSettingSection(
    PremadeHabit premadeHabit,
    BuildContext context,
  ) {
    // Allow changing unit only if the premade habit's unit is not "times"
    // and if the premade habit's unit is:
    // - A custom unit not linked to another premade habit
    final allowChangingUnit =
        (premadeHabit.habitUnit.id != DefaultDbData.unitTimesId) &&
        !premadeHabit.habitUnit.isClonedFromPremade &&
        !premadeHabit.habitUnit.isTemplate;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Goal settings:',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            children: [
              Flexible(
                child: ReactiveAppNumberInput(
                  formControlName: amountFieldKey,
                  showIncrementDecrementButtons: false,
                  labelText: '0',
                  showErrorText: false,
                  onChange: (_) => _updateProjections(context),
                ),
              ),

              if (allowChangingUnit) ...[
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  flex: 2,
                  child: HabitUnitSelector(
                    allowedUnitType: premadeHabit.acceptedUnitType,
                    formControlName: unitFieldKey,
                    showErrorText: false,
                    allowCustomUnits: false,
                    onChange: (_) => _updateProjections(context),
                  ),
                ),
                const SizedBox(width: 10),
              ] else ...[
                const SizedBox(width: 10),
                AppText.body(
                  '${premadeHabit.habitUnit.name} ',
                  boldText: true,
                  colorType: AppColorType.textLight,
                ),
              ],

              AppText.body(
                'per',
                boldText: true,
                colorType: AppColorType.textLight,
              ),
              const SizedBox(width: 10),
              Flexible(
                flex: 2,
                child: ReactiveAppDropdownSelect<GoalIntervalType>(
                  formControlName: intervalFieldKey,
                  items: [
                    SelectItem<GoalIntervalType>(
                      value: GoalIntervalType.perDay,
                      label: 'Day',
                    ),
                    SelectItem<GoalIntervalType>(
                      value: GoalIntervalType.perWeek,
                      label: 'Week',
                    ),
                    SelectItem<GoalIntervalType>(
                      value: GoalIntervalType.perMonth,
                      label: 'Month',
                    ),
                  ],
                  onChange: (_) => _updateProjections(context),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppText.medium(
          _buildRecommendedText(premadeHabit),
          colorType: AppColorType.textLight,
        ),
      ],
    );
  }

  Widget _buildStatsSection(PremadeHabit premadeHabit, BuildContext context) {
    return HabitStatsSection.fromPremadeHabit(premadeHabit);
  }

  void _updateProjections(BuildContext context) {
    final amount = _form.control(amountFieldKey).value as int?;
    final interval = _form.control(intervalFieldKey).value as GoalIntervalType?;
    final showIntervalType =
        _form.control(repetitionIntervalTypeFieldKey).value
            as ShowHabitIntervalType?;
    final selectedDays =
        _form.control(repetitionDaysFieldKey).value as List<int>?;
    final selectedUnit = _form.control(unitFieldKey).value as HabitUnit?;

    if (amount != null &&
        interval != null &&
        showIntervalType != null &&
        selectedDays != null) {
      context.read<PremadeHabitDetailBloc>().add(
        PremadeHabitDetailBlocEvent.goalSettingsUpdate(
          GoalSettingsUpdateDto(
            goalValue: amount,
            perIntervalType: interval,
            showHabitIntervalType: showIntervalType,
            selectedDays: selectedDays,
            selectedUnit: selectedUnit,
          ),
        ),
      );
    }
  }

  String _buildRecommendedText(PremadeHabit premadeHabit) {
    final defaultInterval = premadeHabit.habitIntervals.first;
    final goalAmount = defaultInterval.completionGoal.toInt();
    final intervalName = defaultInterval.getIntervalReadableName();
    final unitName = premadeHabit.habitUnit.name;

    return 'Recommended: at least $goalAmount $unitName per $intervalName';
  }

  Widget _buildTopChip(String text) {
    return AppContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.smx,
        vertical: AppSpacing.xs,
      ),
      backgroundColor: AppColorType.primaryTransparent,
      child: AppText.medium(
        text,
        boldText: true,
        colorType: AppColorType.primary,
      ),
    );
  }

  Widget _buildBadHabitChip() {
    return AppContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.smx,
        vertical: AppSpacing.xs,
      ),
      backgroundColor: AppColorType.ternaryTransparent,
      child: AppText.medium(
        'Bad Habit',
        boldText: true,
        colorType: AppColorType.ternary,
      ),
    );
  }

  Widget _buildTopSection(PremadeHabit premadeHabit, Habit? existingHabit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (premadeHabit.isBadHabit) ...[
              _buildBadHabitChip(),
              const SizedBox(width: AppSpacing.sm),
            ],
            _buildTopChip(premadeHabit.categoryType.displayName),
            const SizedBox(width: AppSpacing.sm),
            if (premadeHabit.numberOfUsers > 0) ...[
              _buildTopChip(
                '${premadeHabit.numberOfUsers} follower${premadeHabit.numberOfUsers == 1 ? '' : 's'}',
              ),
            ],
          ],
        ),

        // Show author info
        if (premadeHabit.author != null) ...[
          const SizedBox(height: AppSpacing.sm),
          AuthorAttribution(author: premadeHabit.author!),
        ],

        const SizedBox(height: AppSpacing.smx),

        AppText.heading(
          null,
          textSpan: TextSpan(
            children: [
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: AppIcon(
                    icon: HabitIconService.getIconData(premadeHabit.habitIcon),
                    size: 30,
                    color: AppColorType.ternary,
                  ),
                ),
              ),
              TextSpan(text: premadeHabit.name),
            ],
          ),
        ),

        if (premadeHabit.description.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            premadeHabit.description,
            colorType: AppColorType.textLight,
          ),
        ],
      ],
    );
  }

  Widget _buildImageSection(PremadeHabit habit) {
    // System premade bad habits show the demon image over a dungeon background.
    // User-published habits (author != null) and good habits use the banner.
    if (habit.isBadHabit && habit.author == null) {
      return DemonHeroImage(categoryType: habit.categoryType);
    }

    return HabitBannerImage(
      habitId: habit.id,
      bannerImageLocalPath: habit.bannerImageLocalPath,
      customBannerImageFilename: habit.customBannerImageFilename,
      height: 300,
      fit: BoxFit.cover,
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return Center(
      child: TryAgainPlaceholder(
        message: 'Error loading premade habit',
        onTryAgain: () {
          context.read<PremadeHabitDetailBloc>().add(
            PremadeHabitDetailBlocEvent.loadPremadeHabit(
              widget.premadeHabitId,
              isFromCache: widget.isFromCache,
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoadingBody() {
    return const Center(
      child: AppLoader(loadingMessage: 'Loading premade habits...'),
    );
  }
}
