import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/connectivity/connectivity_bloc.dart';
import 'package:scope/app/services/crop_config.dart';
import 'package:scope/app/services/date_namer_service.dart';
import 'package:scope/app/services/date_picker_service.dart';
import 'package:scope/app/services/image_picker_service.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/services/time_picker_service.dart';
import 'package:scope/app/ui/modals/notification_permission_denied_modal.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/domain/services/habit_projection_calculation_service.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_modification_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope/features/habits/domain/usecases/dto/update_published_habit_dto.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/habits/presentation/modals/banner_upload_modals.dart';
import 'package:scope/features/habits/presentation/modals/delete_habit_modal.dart';
import 'package:scope/features/habits/presentation/modals/reset_habit_modals.dart';
import 'package:scope/features/habits/presentation/modals/unlink_premade_habit_modal.dart';
import 'package:scope/features/habits/presentation/modals/unpublish_habit_modal.dart';
import 'package:scope/features/habits/presentation/pages/habit_repetition_page/habit_repetition_setup_page.dart';
import 'package:scope/features/habits/presentation/pages/modify_habit_page/bloc/habit_modification_bloc.dart';
import 'package:scope/features/habits/presentation/services/habit_slot_guard.dart';
import 'package:scope/features/habits/presentation/widgets/banner_image_selector.dart';
import 'package:scope/features/habits/presentation/widgets/category_selector/habit_category_selector.dart';
import 'package:scope/features/habits/presentation/widgets/habit_banner_image.dart';
import 'package:scope/features/habits/presentation/widgets/habit_slot_limit_banner.dart';
import 'package:scope/features/habits/presentation/widgets/habit_stat_points_editor.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/habit_unit_selector.dart';
import 'package:scope/features/notification/domain/usecases/notification_permission_result.dart';
import 'package:scope/features/notification/domain/usecases/request_notification_permission_usecase.dart';
import 'package:scope/features/soldiers/domain/services/soldier_class_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/reminder_utils.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class ModifyHabitPage extends StatefulWidget {
  const ModifyHabitPage({
    super.key,
    this.existingHabitId,
    this.premadeHabitIdToUpdate,
    this.selectedIntervalType,
  }) : assert(
         existingHabitId == null || premadeHabitIdToUpdate == null,
         'Cannot provide both existingHabitId and premadeHabitIdToUpdate',
       );

  final String? existingHabitId;
  final String? premadeHabitIdToUpdate;
  final GoalIntervalType? selectedIntervalType;

  bool get isEditingPublishedHabit => premadeHabitIdToUpdate != null;

  @override
  State<ModifyHabitPage> createState() => _ModifyHabitPageState();
}

class _ModifyHabitPageState extends State<ModifyHabitPage> {
  late FormGroup _form;

  final String nameFieldKey = 'name_field';
  final String descFieldKey = 'desc_field';
  final String amountFieldKey = 'amount_field';
  final String unitFieldKey = 'unit_field';
  final String intervalFieldKey = 'interval_field';
  final String repetitionIntervalTypeFieldKey =
      'repetition_interval_type_field';
  final String repetitionDaysFieldKey = 'repetition_days_field';
  final String iconFieldKey = 'icon_field';
  final String isPublicFieldKey = 'is_public_field';
  final String startDateFieldKey = 'start_date_field';
  final String hasEndDateFieldKey = 'has_end_date_field';
  final String endDateFieldKey = 'end_date_field';
  final String isBadHabitFieldKey = 'is_bad_habit_field';
  final String habitCategoryFieldKey = 'habit_category_field';
  final String statStrengthFieldKey = 'stat_strength_field';
  final String statIntelligenceFieldKey = 'stat_intelligence_field';
  final String statSocialFieldKey = 'stat_social_field';
  final String statVitalityFieldKey = 'stat_vitality_field';
  final String statClarityFieldKey = 'stat_clarity_field';
  final String statCharismaFieldKey = 'stat_charisma_field';
  final String statWillpowerFieldKey = 'stat_willpower_field';
  final String hasReminderFieldKey = 'has_reminder_field';
  final String reminderMinuteOfDayFieldKey = 'reminder_minute_of_day_field';

  @override
  void initState() {
    super.initState();

    // Manually trigger connectivity check to get current status
    // and determine if interval edits should be disabled
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ConnectivityBloc>().add(
        const ConnectivityBlocEvent.checkConnectivity(),
      );
    });

    // Initialize form with default values - will be populated when data loads
    _form = FormGroup({
      amountFieldKey: FormControl<int>(
        value: 1,
        validators: [Validators.required, Validators.min(1)],
      ),
      nameFieldKey: FormControl<String>(
        value: '',
        validators: [Validators.required],
      ),
      descFieldKey: FormControl<String>(value: ''),
      unitFieldKey: FormControl<HabitUnit>(
        value: HabitUnit.empty(DefaultDbData.unitTimesId),
        validators: [Validators.required],
      ),
      intervalFieldKey: FormControl<GoalIntervalType>(
        value: widget.selectedIntervalType ?? GoalIntervalType.perDay,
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
      iconFieldKey: FormControl<HabitIconKey?>(
        value:
            HabitIconService.defaultIcons[Random().nextInt(
              HabitIconService.defaultIcons.length,
            )],
        validators: [Validators.required],
      ),
      isPublicFieldKey: FormControl<bool>(
        value: false,
        validators: [Validators.required],
      ),
      startDateFieldKey: FormControl<DateTime>(
        value: DateTime.now().getStartOfDay(),
        validators: [Validators.required],
      ),
      hasEndDateFieldKey: FormControl<bool>(
        value: false,
        validators: [Validators.required],
      ),
      endDateFieldKey: FormControl<DateTime?>(),
      isBadHabitFieldKey: FormControl<bool>(
        value: false,
        validators: [Validators.required],
      ),
      habitCategoryFieldKey: FormControl<HabitCategoryType>(
        value: HabitCategoryType.fitness,
        validators: [Validators.required],
      ),
      statStrengthFieldKey: FormControl<int>(value: 0),
      statIntelligenceFieldKey: FormControl<int>(value: 0),
      statSocialFieldKey: FormControl<int>(value: 0),
      statVitalityFieldKey: FormControl<int>(value: 0),
      statClarityFieldKey: FormControl<int>(value: 0),
      statCharismaFieldKey: FormControl<int>(value: 0),
      statWillpowerFieldKey: FormControl<int>(value: 0),
      hasReminderFieldKey: FormControl<bool>(value: false),
      reminderMinuteOfDayFieldKey: FormControl<int>(
        value: generateRandomReminderMinuteOfDay(),
      ),
    });

    // Listen to isBadHabit toggle during new habit creation.
    // The toggle is hidden for existing/published habits, so this only
    // fires when the user toggles it on the new habit form.
    _form.control(isBadHabitFieldKey).valueChanges.listen((isBadHabit) {
      if (widget.existingHabitId != null || widget.isEditingPublishedHabit) {
        return;
      }
      if (isBadHabit == true) {
        _form.control(amountFieldKey).value = 0;
        _form.control(intervalFieldKey).value = GoalIntervalType.perDay;
        _form.control(repetitionIntervalTypeFieldKey).value =
            ShowHabitIntervalType.daily;
        _form.control(repetitionDaysFieldKey).value = [1, 2, 3, 4, 5, 6, 7];

        _form.control(amountFieldKey).setValidators([
          Validators.required,
          Validators.min(0),
        ]);
      } else {
        _form.control(amountFieldKey).value = 1;
        _form.control(amountFieldKey).setValidators([
          Validators.required,
          Validators.min(1),
        ]);
      }
      _form.control(amountFieldKey).updateValueAndValidity();

      // Negate stat values when toggling
      final statKeys = [
        statStrengthFieldKey,
        statIntelligenceFieldKey,
        statSocialFieldKey,
        statVitalityFieldKey,
        statClarityFieldKey,
        statCharismaFieldKey,
        statWillpowerFieldKey,
      ];
      for (final key in statKeys) {
        final current = _form.control(key).value as int? ?? 0;
        _form.control(key).value = -current;
      }

      _form.control(habitCategoryFieldKey).value = isBadHabit == true
          ? HabitCategoryType.wrath
          : HabitCategoryType.fitness;
    });
  }

  void _initializeFormValues(HabitModificationBlocState state) {
    final existingHabit = state.existingHabit;
    final premadeHabit = state.connectedPremadeHabit;
    final premadeInterval = premadeHabit?.habitIntervals.isNotEmpty ?? false
        ? premadeHabit!.habitIntervals.first
        : null;

    // When editing published habit, prioritize premade habit data
    // When editing local habit, prioritize existing habit data
    final isEditingPublished = widget.isEditingPublishedHabit;

    // Update form values with loaded data (don't recreate form)
    _form.control(amountFieldKey).value = isEditingPublished
        ? (premadeInterval?.completionGoal.toInt() ??
              existingHabit?.getCurrentInterval()?.completionGoal.toInt() ??
              1)
        : (existingHabit?.getCurrentInterval()?.completionGoal.toInt() ??
              premadeInterval?.completionGoal.toInt() ??
              1);
    _form.control(nameFieldKey).value = isEditingPublished
        ? (premadeHabit?.name ?? existingHabit?.name ?? '')
        : (existingHabit?.name ?? premadeHabit?.name ?? '');
    _form.control(descFieldKey).value = isEditingPublished
        ? (premadeHabit?.description ?? existingHabit?.description ?? '')
        : (existingHabit?.description ?? premadeHabit?.description ?? '');
    final loadedUnit = isEditingPublished
        ? (premadeHabit?.habitUnit ?? existingHabit?.habitUnit)
        : (existingHabit?.habitUnit ?? premadeHabit?.habitUnit);
    if (loadedUnit != null) {
      _form.control(unitFieldKey).value = loadedUnit;
    }

    _form.control(intervalFieldKey).value = isEditingPublished
        ? (premadeInterval?.goalIntervalType ??
              existingHabit?.getCurrentInterval()?.goalIntervalType ??
              widget.selectedIntervalType ??
              GoalIntervalType.perDay)
        : (existingHabit?.getCurrentInterval()?.goalIntervalType ??
              premadeInterval?.goalIntervalType ??
              widget.selectedIntervalType ??
              GoalIntervalType.perDay);
    _form.control(repetitionIntervalTypeFieldKey).value = isEditingPublished
        ? (premadeInterval?.showHabitIntervalType ??
              existingHabit?.getCurrentInterval()?.showHabitIntervalType ??
              ShowHabitIntervalType.daily)
        : (existingHabit?.getCurrentInterval()?.showHabitIntervalType ??
              premadeInterval?.showHabitIntervalType ??
              ShowHabitIntervalType.daily);
    _form.control(repetitionDaysFieldKey).value = isEditingPublished
        ? (premadeInterval?.showHabitOnDays
                  .split(',')
                  .map(int.tryParse)
                  .whereType<int>()
                  .toList() ??
              existingHabit
                  ?.getCurrentInterval()
                  ?.showHabitOnDays
                  .split(',')
                  .map(int.tryParse)
                  .whereType<int>()
                  .toList() ??
              [1, 2, 3, 4, 5, 6, 7])
        : (existingHabit
                  ?.getCurrentInterval()
                  ?.showHabitOnDays
                  .split(',')
                  .map(int.tryParse)
                  .whereType<int>()
                  .toList() ??
              premadeInterval?.showHabitOnDays
                  .split(',')
                  .map(int.tryParse)
                  .whereType<int>()
                  .toList() ??
              [1, 2, 3, 4, 5, 6, 7]);
    _form.control(iconFieldKey).value = isEditingPublished
        ? (premadeHabit != null
              ? premadeHabit.habitIcon
              : existingHabit != null
              ? existingHabit.habitIcon
              : HabitIconService.defaultIcons[Random().nextInt(
                  HabitIconService.defaultIcons.length,
                )])
        : (existingHabit != null
              ? existingHabit.habitIcon
              : premadeHabit != null
              ? premadeHabit.habitIcon
              : HabitIconService.defaultIcons[Random().nextInt(
                  HabitIconService.defaultIcons.length,
                )]);
    _form.control(startDateFieldKey).value = existingHabit != null
        ? existingHabit.startDate.getStartOfDay()
        : DateTime.now().getStartOfDay();
    _form.control(hasEndDateFieldKey).value = existingHabit?.endDate != null;
    _form.control(endDateFieldKey).value = existingHabit?.endDate;
    final isBadHabit = isEditingPublished
        ? (premadeHabit?.isBadHabit ?? existingHabit?.isBadHabit ?? false)
        : (existingHabit?.isBadHabit ?? false);
    _form.control(isBadHabitFieldKey).value = isBadHabit;

    // Set validators based on isBadHabit value
    if (isBadHabit) {
      _form.control(amountFieldKey).setValidators([
        Validators.required,
        Validators.min(0), // Allow 0 for bad habits
      ]);
    } else {
      _form.control(amountFieldKey).setValidators([
        Validators.required,
        Validators.min(1), // Require at least 1 for good habits
      ]);
    }
    _form.control(amountFieldKey).updateValueAndValidity();

    final loadedCategory = isEditingPublished
        ? (premadeHabit?.categoryType ?? existingHabit?.categoryType)
        : (existingHabit?.categoryType ?? premadeHabit?.categoryType);
    if (loadedCategory != null) {
      _form.control(habitCategoryFieldKey).value = loadedCategory;
    }

    // Initialize stat values
    _form.control(statStrengthFieldKey).value = isEditingPublished
        ? (premadeHabit?.statStrength ?? 0)
        : (existingHabit?.statStrength ?? 0);
    _form.control(statIntelligenceFieldKey).value = isEditingPublished
        ? (premadeHabit?.statIntelligence ?? 0)
        : (existingHabit?.statIntelligence ?? 0);
    _form.control(statSocialFieldKey).value = isEditingPublished
        ? (premadeHabit?.statSocial ?? 0)
        : (existingHabit?.statSocial ?? 0);
    _form.control(statVitalityFieldKey).value = isEditingPublished
        ? (premadeHabit?.statVitality ?? 0)
        : (existingHabit?.statVitality ?? 0);
    _form.control(statClarityFieldKey).value = isEditingPublished
        ? (premadeHabit?.statClarity ?? 0)
        : (existingHabit?.statClarity ?? 0);
    _form.control(statCharismaFieldKey).value = isEditingPublished
        ? (premadeHabit?.statCharisma ?? 0)
        : (existingHabit?.statCharisma ?? 0);
    _form.control(statWillpowerFieldKey).value = isEditingPublished
        ? (premadeHabit?.statWillpower ?? 0)
        : (existingHabit?.statWillpower ?? 0);

    // Initialize reminder fields (not applicable for published habits)
    if (!isEditingPublished && existingHabit != null) {
      final hasReminder = existingHabit.reminderMinuteOfDay != null;
      _form.control(hasReminderFieldKey).value = hasReminder;
      if (hasReminder) {
        _form.control(reminderMinuteOfDayFieldKey).value =
            existingHabit.reminderMinuteOfDay;
      }
    }
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HabitModificationBloc>()
        ..add(
          HabitModificationBlocEvent.loadHabits(
            existingHabitId: widget.existingHabitId,
            premadeHabitIdToUpdate: widget.premadeHabitIdToUpdate,
          ),
        ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<HabitModificationBloc, HabitModificationBlocState>(
            listenWhen: (previous, current) =>
                previous.blocStatus != current.blocStatus,
            listener: (context, state) {
              // Initialize form values once when data is loaded
              if (state.blocStatus == HabitModificationBlocStatus.success) {
                _initializeFormValues(state);
              }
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
        child: BlocBuilder<HabitModificationBloc, HabitModificationBlocState>(
          builder: (context, state) {
            return PageRoot(
              title: getPageTitle(state),
              trailingTitleIcon: Icons.check_rounded,
              smallAppBar: true,
              smallAppBarSubTitle: widget.isEditingPublishedHabit
                  ? 'Public habit version'
                  : null,
              actions: _buildAppbarActions(context, state),
              body: _buildPageBody(state),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPageBody(HabitModificationBlocState state) {
    switch (state.blocStatus) {
      case HabitModificationBlocStatus.initial:
      case HabitModificationBlocStatus.loading:
        return const Center(child: AppLoader());
      case HabitModificationBlocStatus.error:
        return Center(child: AppText.body('Failed to load habit data'));
      case HabitModificationBlocStatus.success:
        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: Builder(builder: (context) => _buildBody(context, state)),
        );
    }
  }

  String getPageTitle(HabitModificationBlocState state) {
    if (widget.isEditingPublishedHabit) {
      return 'Update published habit';
    } else if (state.existingHabit != null) {
      return 'Update habit';
    } else {
      return 'New custom habit';
    }
  }

  Widget _buildBody(BuildContext context, HabitModificationBlocState state) {
    return BlocBuilder<ConnectivityBloc, ConnectivityBlocState>(
      builder: (context, connectivityState) {
        final isOffline = !connectivityState.isConnected;
        // Only disable interval editing when offline AND editing existing habit
        // New habits can be created offline without sync issues
        final shouldDisableIntervals = isOffline && state.existingHabit != null;

        return ReactiveForm(
          formGroup: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (state.existingHabit == null) const HabitSlotLimitBanner(),
              _buildPublishedHabitBanner(state),
              _buildNameField(),
              const SizedBox(height: AppSpacing.sm),
              _buildDescField(),
              const SizedBox(height: AppSpacing.md),
              _buildHabitIconSelector(),
              const SizedBox(height: AppSpacing.md),
              if (shouldDisableIntervals) ...[
                _buildOfflineWarning(),
                const SizedBox(height: AppSpacing.md),
              ],

              _buildIsBadHabitSection(state),
              const SizedBox(height: AppSpacing.md),

              _buildCompletionGoalSection(
                state,
                isOffline: shouldDisableIntervals,
              ),
              const SizedBox(height: AppSpacing.md),
              _buildHabitTimingSection(
                state,
                isOffline: shouldDisableIntervals,
              ),
              if (!widget.isEditingPublishedHabit) ...[
                const SizedBox(height: AppSpacing.md),
                _buildReminderSection(),
              ],
              const SizedBox(height: AppSpacing.lg),
              _buildHabitCategorySection(state),

              const SizedBox(height: AppSpacing.lg),
              HabitStatPointsEditor(
                statStrengthFieldKey: statStrengthFieldKey,
                statIntelligenceFieldKey: statIntelligenceFieldKey,
                statSocialFieldKey: statSocialFieldKey,
                statVitalityFieldKey: statVitalityFieldKey,
                statClarityFieldKey: statClarityFieldKey,
                statCharismaFieldKey: statCharismaFieldKey,
                statWillpowerFieldKey: statWillpowerFieldKey,
                isBadHabitFieldKey: isBadHabitFieldKey,
              ),

              if (widget.isEditingPublishedHabit &&
                  state.connectedPremadeHabit != null) ...[
                const SizedBox(height: AppSpacing.lg),
                _buildBannerImageUploadSection(state, context),
                const SizedBox(height: AppSpacing.lg),
                _buildUnpublishSection(context, state),
              ],

              if (widget.existingHabitId != null &&
                  !widget.isEditingPublishedHabit) ...[
                const SizedBox(height: AppSpacing.lg),
                _buildAdvancedSection(context, state),
              ],
              const SizedBox(height: AppSpacing.lg),
              _buildConfirmButton(state),
            ],
          ),
        );
      },
    );
  }

  Widget _buildIsBadHabitSection(HabitModificationBlocState state) {
    if (state.existingHabit == null && !widget.isEditingPublishedHabit) {
      return AppContainer(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.md,
                right: AppSpacing.xs,
              ),
              child: AppText.body('Is Bad habit', boldText: true),
            ),
            const AppTooltip(
              message:
                  'Bad habits count how many days you managed to avoid the bad behaviour. When you complete a bad habit, your streak resets to zero.',
            ),
            const Spacer(),
            const SizedBox(width: AppSpacing.sm),
            ReactiveAppSwitch(formControlName: isBadHabitFieldKey),
          ],
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildPublishedHabitBanner(HabitModificationBlocState state) {
    if (!widget.isEditingPublishedHabit) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppContainer(
          margin: const EdgeInsets.only(
            top: AppSpacing.lg,
            bottom: AppSpacing.md,
          ),
          backgroundColor: AppColorType.primaryTransparent,
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const AppIcon(icon: Icons.public_rounded),
                  const SizedBox(width: AppSpacing.sm),
                  AppText.body(
                    'Editing Published Habit',
                    boldText: true,
                    colorType: AppColorType.primary,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              AppText.body(
                'You are editing the published version of this habit. Changes will affect all users who have added this habit.',
                colorType: AppColorType.textPrimary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBannerImageUploadSection(
    HabitModificationBlocState state,
    BuildContext context,
  ) {
    final hasSelectedImage = state.selectedBannerImageData != null;
    final isUploading = state.isUploadingBanner;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(
          title: 'Public Habit Image',
          icon: Icons.image_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        _buildBannerImageSection(context, state, state.connectedPremadeHabit!),
        if (hasSelectedImage) ...[
          const SizedBox(height: AppSpacing.md),
          AppButton.largePrimary(
            text: isUploading ? 'Uploading...' : 'Upload Banner Image',
            onPressed: isUploading
                ? () {}
                : () => _confirmAndUploadBanner(
                    context,
                    state,
                    state.connectedPremadeHabit!.id,
                  ),
            icon: isUploading ? null : Icons.cloud_upload_rounded,
            isLoading: isUploading,
            loadingText: 'Uploading...',
            disabled: isUploading,
          ),
        ],
      ],
    );
  }

  Widget _buildBannerImageSection(
    BuildContext context,
    HabitModificationBlocState state,
    PremadeHabit premadeHabit,
  ) {
    // Get bloc reference here while we have valid context
    final bloc = BlocProvider.of<HabitModificationBloc>(context);

    return BannerImageSelector(
      selectedImageData: state.selectedBannerImageData,
      onTap: () => _onSelectBannerImage(context, bloc),
      placeholder: HabitBannerImage(
        habitId: premadeHabit.id,
        customBannerImageFilename: premadeHabit.customBannerImageFilename,
        height: 180,
        largeRadius: true,
      ),
    );
  }

  Future<void> _onSelectBannerImage(
    BuildContext context,
    HabitModificationBloc bloc,
  ) async {
    final imagePickerService = getIt<ImagePickerService>();

    final result = await imagePickerService.pickAndProcessImage(
      context,
      cropConfig: CropConfig.habitBanner,
    );

    switch (result) {
      case Failure(:final message):
        if (message != ImagePickerService.canceledErrorCode &&
            context.mounted) {
          getIt<SnackBarService>().showSnackBar(
            message: message,
            type: SnackBarType.error,
          );
        }
      case Success(:final value):
        if (context.mounted) {
          bloc.add(
            HabitModificationBlocEvent.selectBannerImage(
              imageData: value.imageData,
              contentType: value.contentType,
            ),
          );
        }
    }
  }

  Future<void> _confirmAndUploadBanner(
    BuildContext context,
    HabitModificationBlocState state,
    String premadeHabitId,
  ) async {
    // Get bloc reference before async operation to avoid context issues
    final bloc = BlocProvider.of<HabitModificationBloc>(context);

    await BannerUploadModal.showBannerUploadConfirmationDialog(context, () {
      bloc.add(
        HabitModificationBlocEvent.uploadBannerImage(
          premadeHabitId: premadeHabitId,
        ),
      );
    });
  }

  Widget _buildOfflineWarning() {
    return AppContainer(
      backgroundColor: AppColorType.errorTransparent,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.cloud_off_rounded,
                color: AppColorType.error,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body(
                'Offline Mode',
                boldText: true,
                colorType: AppColorType.error,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            'Updating habit goal and timing is disabled when offline due to potential synchronization issues. Connect to the internet to update these values.',
            colorType: AppColorType.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmButton(HabitModificationBlocState state) {
    String buttonText;
    if (widget.isEditingPublishedHabit) {
      buttonText = 'Update published habit';
    } else if (state.existingHabit != null) {
      buttonText = 'Update habit';
    } else {
      buttonText = 'Create habit';
    }

    return ReactiveFormConsumer(
      builder: (context, form, child) {
        final isFormValid = form.valid;
        return AppButton.largePrimary(
          fullWidth: true,
          tallButton: true,
          disabled: !isFormValid,
          icon: Icons.check_rounded,
          text: buttonText,
          onPressed: () {
            _submitForm(state);
          },
        );
      },
    );
  }

  void _submitForm(HabitModificationBlocState state) {
    if (_form.valid) {
      // Handle form submission logic here
    } else {
      _form.markAllAsTouched();
    }

    // Mark all fields as touched to show validation errors
    _form.markAllAsTouched();

    if (!_form.valid) {
      return;
    }

    if (widget.isEditingPublishedHabit) {
      // Update published premade habit via API
      final updateDto = _constructUpdatePublishedHabitDto(state);
      context.read<HabitBloc>().add(
        HabitBlocEvent.updatePublishedHabit(updateDto),
      );
    } else if (state.existingHabit != null) {
      // Update user's habit
      final updateDto = _constructUpdatedHabitDto(state);
      context.read<HabitBloc>().add(HabitBlocEvent.updateHabit(updateDto));
    } else {
      // Create new habit
      if (!checkHabitSlotAndShowModal(context)) return;
      final creationDto = _constructNewHabitDto();
      context.read<HabitBloc>().add(HabitBlocEvent.createHabit(creationDto));
      // Navigation handled by BlocListener on HabitBloc.lastCreatedHabitId
      return;
    }

    context.pop();
  }

  UpdatePublishedHabitDto _constructUpdatePublishedHabitDto(
    HabitModificationBlocState state,
  ) {
    final premadeHabit = state.connectedPremadeHabit!;
    final repetitionDays =
        _form.control(repetitionDaysFieldKey).value as List<int>? ?? [];

    return UpdatePublishedHabitDto(
      premadeHabitId: premadeHabit.id,
      habitName: _form.control(nameFieldKey).value as String,
      description: _form.control(descFieldKey).value as String? ?? '',
      isBadHabit: premadeHabit.isBadHabit,
      iconCode: (_form.control(iconFieldKey).value as HabitIconKey).name,
      categoryType:
          _form.control(habitCategoryFieldKey).value as HabitCategoryType,
      goalIntervalType:
          _form.control(intervalFieldKey).value as GoalIntervalType,
      showHabitIntervalType:
          _form.control(repetitionIntervalTypeFieldKey).value
              as ShowHabitIntervalType,
      showHabitOnDays: repetitionDays.map((day) => day.toString()).join(','),
      completionGoal: (_form.control(amountFieldKey).value as int).toDouble(),
      statStrength: _form.control(statStrengthFieldKey).value as int?,
      statIntelligence: _form.control(statIntelligenceFieldKey).value as int?,
      statSocial: _form.control(statSocialFieldKey).value as int?,
      statVitality: _form.control(statVitalityFieldKey).value as int?,
      statClarity: _form.control(statClarityFieldKey).value as int?,
      statCharisma: _form.control(statCharismaFieldKey).value as int?,
      statWillpower: _form.control(statWillpowerFieldKey).value as int?,
    );
  }

  HabitModificationDto _constructUpdatedHabitDto(
    HabitModificationBlocState state,
  ) {
    final existingHabit = state.existingHabit!;
    final currentInterval = existingHabit.getCurrentInterval()!;

    // Get form values
    final name = _form.control(nameFieldKey).value as String;
    final description = _form.control(descFieldKey).value as String? ?? '';
    final goalIntervalType =
        _form.control(intervalFieldKey).value as GoalIntervalType;
    final showHabitIntervalType =
        _form.control(repetitionIntervalTypeFieldKey).value
            as ShowHabitIntervalType;
    final repetitionDays =
        _form.control(repetitionDaysFieldKey).value as List<int>? ?? [];
    final showHabitOnDays = repetitionDays
        .map((day) => day.toString())
        .join(',');
    final completionGoal = (_form.control(amountFieldKey).value as int)
        .toDouble();
    final unit = _form.control(unitFieldKey).value as HabitUnit;
    final iconCode =
        (_form.control(iconFieldKey).value as HabitIconKey?)?.name ?? '';
    final endDate = _form.control(endDateFieldKey).value as DateTime?;
    final hasEndDate = _form.control(hasEndDateFieldKey).value as bool;

    return HabitModificationDto(
      originalHabit: existingHabit,
      // TODO(dev): ask user if they want to apply changes from now on or retroactively
      fromNowOn: false,
      name: name != existingHabit.name ? name : null,
      description: description != existingHabit.description
          ? description
          : null,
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
      habitUnitChoice: unit != existingHabit.habitUnit
          ? ExistingHabitUnit(unit)
          : null,
      goalUnitChoice: unit != existingHabit.habitUnit
          ? ExistingHabitUnit(unit)
          : null,
      iconCode: iconCode != existingHabit.habitIcon.name ? iconCode : null,
      // endDate semantics:
      //   - user toggled "has end date" off → clear via `clearEndDate: true`
      //   - user kept endDate unchanged → omit (preserves existing)
      //   - user changed endDate → send new value
      endDate: hasEndDate && endDate != existingHabit.endDate ? endDate : null,
      clearEndDate: !hasEndDate && existingHabit.endDate != null,
      statStrength:
          (_form.control(statStrengthFieldKey).value as int? ?? 0) !=
              (existingHabit.statStrength ?? 0)
          ? _form.control(statStrengthFieldKey).value as int?
          : null,
      statIntelligence:
          (_form.control(statIntelligenceFieldKey).value as int? ?? 0) !=
              (existingHabit.statIntelligence ?? 0)
          ? _form.control(statIntelligenceFieldKey).value as int?
          : null,
      statSocial:
          (_form.control(statSocialFieldKey).value as int? ?? 0) !=
              (existingHabit.statSocial ?? 0)
          ? _form.control(statSocialFieldKey).value as int?
          : null,
      statVitality:
          (_form.control(statVitalityFieldKey).value as int? ?? 0) !=
              (existingHabit.statVitality ?? 0)
          ? _form.control(statVitalityFieldKey).value as int?
          : null,
      statClarity:
          (_form.control(statClarityFieldKey).value as int? ?? 0) !=
              (existingHabit.statClarity ?? 0)
          ? _form.control(statClarityFieldKey).value as int?
          : null,
      statCharisma:
          (_form.control(statCharismaFieldKey).value as int? ?? 0) !=
              (existingHabit.statCharisma ?? 0)
          ? _form.control(statCharismaFieldKey).value as int?
          : null,
      statWillpower:
          (_form.control(statWillpowerFieldKey).value as int? ?? 0) !=
              (existingHabit.statWillpower ?? 0)
          ? _form.control(statWillpowerFieldKey).value as int?
          : null,
      reminderMinuteOfDay: _getReminderMinuteOfDay(),
      clearReminder:
          _form.control(hasReminderFieldKey).value == false &&
          existingHabit.reminderMinuteOfDay != null,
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

  HabitCreationDto _constructNewHabitDto() {
    final unit = _form.control(unitFieldKey).value as HabitUnit;
    final isBadHabit = _form.control(isBadHabitFieldKey).value as bool;
    final hasEndDate = _form.control(hasEndDateFieldKey).value as bool;

    // For bad habits, use defaults: goal=0, interval=daily, repetition=daily with all days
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
      name: _form.control(nameFieldKey).value as String,
      description: _form.control(descFieldKey).value as String? ?? '',
      isBadHabit: isBadHabit,
      goalIntervalType: goalIntervalType,
      showHabitIntervalType: showHabitIntervalType,
      showHabitOnDays: repetitionDays.map((day) => day.toString()).join(','),
      completionGoal: completionGoal,
      habitUnitChoice: ExistingHabitUnit(unit),
      goalUnitChoice: ExistingHabitUnit(unit),
      iconCode:
          (_form.control(iconFieldKey).value as HabitIconKey?)?.name ?? '',
      startDate: _form.control(startDateFieldKey).value as DateTime,
      endDate: hasEndDate
          ? _form.control(endDateFieldKey).value as DateTime?
          : null,
      category: _form.control(habitCategoryFieldKey).value as HabitCategoryType,
      statStrength: _form.control(statStrengthFieldKey).value as int?,
      statIntelligence: _form.control(statIntelligenceFieldKey).value as int?,
      statSocial: _form.control(statSocialFieldKey).value as int?,
      statVitality: _form.control(statVitalityFieldKey).value as int?,
      statClarity: _form.control(statClarityFieldKey).value as int?,
      statCharisma: _form.control(statCharismaFieldKey).value as int?,
      statWillpower: _form.control(statWillpowerFieldKey).value as int?,
      reminderMinuteOfDay: _getReminderMinuteOfDay(),
    );
  }

  Widget _buildAdvancedSection(
    BuildContext context,
    HabitModificationBlocState state,
  ) {
    return AppDropdown(
      dropdownTitle: 'Advanced',
      titleColor: AppColorType.textDark,
      arrowColor: AppColorType.textDark,
      initiallyExpanded: false,
      children: [
        _buildPublishControlls(state),
        const SizedBox(height: AppSpacing.xl),

        if (state.existingHabit != null) ...[_buildDangerZone(context, state)],

        // Show unlink option for custom published habits with existing habit
        if (state.existingHabit != null &&
            state.existingHabit!.premadeHabitId != null &&
            state.existingHabit!.isPublished == false &&
            state.connectedPremadeHabit?.author != null) ...[
          const SizedBox(height: AppSpacing.lg),
          _buildUnlinkSection(context, state),
        ],
      ],
    );
  }

  Widget _buildUnlinkSection(
    BuildContext context,
    HabitModificationBlocState state,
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
            final bloc = context.read<HabitModificationBloc>();
            final existingHabit = state.existingHabit!;
            UnlinkPremadeHabitModal.show(context).then((confirmed) {
              if (confirmed && context.mounted) {
                bloc.add(
                  HabitModificationBlocEvent.unlinkPremadeHabit(existingHabit),
                );
              }
            });
          },
        ),
      ],
    );
  }

  Widget _buildUnpublishSection(
    BuildContext context,
    HabitModificationBlocState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Danger zone',
          boldText: true,
          colorType: AppColorType.error,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton.largeDelete(
          boldText: false,
          fullWidth: true,
          icon: Icons.public_off_rounded,
          text: 'Unpublish habit',
          tallButton: true,
          onPressed: () {
            _showUnpublishConfirmation(context, state);
          },
        ),
      ],
    );
  }

  Future<void> _showUnpublishConfirmation(
    BuildContext context,
    HabitModificationBlocState state,
  ) async {
    final confirmed = await UnpublishHabitModal.show(context);

    if (confirmed && context.mounted) {
      final premadeHabit = state.connectedPremadeHabit;
      if (premadeHabit != null) {
        context.read<HabitBloc>().add(
          HabitBlocEvent.archivePublishedHabit(premadeHabit.id),
        );
        context.pop(); // Close the modify page
      }
    }
  }

  Widget _buildDangerZone(
    BuildContext context,
    HabitModificationBlocState state,
  ) {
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
                  final bloc = context.read<HabitModificationBloc>();
                  final existingHabit = state.existingHabit!;
                  DeleteHabitModal.showDeleteHabitConfirmationDialog(
                    context,
                    existingHabit,
                    () {
                      bloc.add(
                        HabitModificationBlocEvent.deleteHabit(existingHabit),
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
                  final bloc = context.read<HabitModificationBloc>();
                  final existingHabit = state.existingHabit!;
                  ResetHabitModal.showResetHabitConfirmationDialog(
                    context,
                    existingHabit,
                    () {
                      bloc.add(
                        HabitModificationBlocEvent.resetHabit(existingHabit),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPublishControlls(HabitModificationBlocState state) {
    return AppContainerDivided(
      items: [
        if (state.existingHabit != null) ...[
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
                          state.existingHabit!.isPublished
                              ? 'Published version'
                              : 'Make habit public',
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
                  text: state.existingHabit!.isPublished
                      ? 'Manage'
                      : 'Setup publish',
                  icon: Icons.public_rounded,
                  onPressed: () {
                    if (state.existingHabit!.isPublished) {
                      if (state.existingHabit?.premadeHabitId != null) {
                        ModifyHabitRoute(
                          premadeHabitIdToUpdate:
                              state.existingHabit!.premadeHabitId,
                        ).push<void>(context);
                      }
                    } else {
                      HabitPublishRoute(
                        habitId: state.existingHabit!.id,
                      ).push<void>(context);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildHabitCategorySection(HabitModificationBlocState state) {
    return ReactiveValueListenableBuilder<bool>(
      formControlName: isBadHabitFieldKey,
      builder: (context, isBadHabitControl, child) {
        final isBadHabit = isBadHabitControl.value ?? false;
        return Column(
          children: [
            _buildHabitCategoryHeader(isBadHabit: isBadHabit),
            const SizedBox(height: AppSpacing.sm),
            AppContainer(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HabitCategorySelector(
                    enableSelection:
                        state.existingHabit == null &&
                        !widget.isEditingPublishedHabit,
                    formControlName: habitCategoryFieldKey,
                    selectedCategory: state.existingHabit?.categoryType,
                    isBadHabit: isBadHabit,
                  ),
                  ReactiveValueListenableBuilder<HabitCategoryType?>(
                    formControlName: habitCategoryFieldKey,
                    builder: (context, categoryControl, child) {
                      final selectedCategory = categoryControl.value;
                      return Padding(
                        padding: const EdgeInsets.only(
                          left: AppSpacing.sm,
                          right: AppSpacing.sm,
                          top: AppSpacing.smx,
                          bottom: AppSpacing.sm,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                AppText.body(
                                  selectedCategory == null
                                      ? (isBadHabit
                                            ? 'Select a category to see demon info'
                                            : 'Select a category to see class info')
                                      : (isBadHabit
                                            ? '${selectedCategory.displayName} Demon'
                                            : '${SoldierClassService.getName(selectedCategory.soldierClass)} Class'),
                                  boldText: true,
                                  colorType: AppColorType.primary,
                                ),
                                AppTooltip(
                                  message: isBadHabit
                                      ? 'Each habit category has a corresponding demon type that represents the negative force of the bad habit. Demons are enemies that you fight by avoiding the bad behavior.'
                                      : 'Each habit category has a corresponding companion class that determines the combat abilities of the habit companion.',
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            AppText.medium(
                              selectedCategory == null
                                  ? (isBadHabit
                                        ? 'Habit category determines the demon type associated with this bad habit. Demons represent the negative forces you fight by avoiding bad behaviors. Each category has a corresponding demon with unique abilities.'
                                        : 'Habit category determines the companion class associated with this habit. For example, fitness habits are associated with the Knight class, while learning habits are linked to the Mage class.')
                                  : (isBadHabit
                                        ? selectedCategory.description
                                        : SoldierClassService.getDescription(
                                            selectedCategory.soldierClass,
                                          )),
                              colorType: AppColorType.textDark,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildReminderSection() {
    return ReactiveValueListenableBuilder<GoalIntervalType?>(
      formControlName: intervalFieldKey,
      builder: (context, intervalControl, child) {
        final isDaily = intervalControl.value == GoalIntervalType.perDay;
        if (!isDaily) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'Habit Reminder',
              icon: Icons.notifications_outlined,
            ),
            const SizedBox(height: AppSpacing.sm),
            ReactiveValueListenableBuilder<bool>(
              formControlName: hasReminderFieldKey,
              builder: (context, hasReminderControl, child) {
                final hasReminder = hasReminderControl.value ?? false;
                return AppContainerDivided(
                  items: [
                    Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: AppSpacing.md,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText.body(
                                  'Remind me',
                                  boldText: true,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                AppText.small(
                                  'Get a notification to complete this habit.',
                                  colorType: AppColorType.textLight,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        AppSwitch(
                          value: hasReminder,
                          onChanged: (value) async {
                            if (value) {
                              final result =
                                  await getIt<
                                    RequestNotificationPermissionUseCase
                                  >()();
                              switch (result) {
                                case NotificationPermissionResult.granted:
                                  _form.control(hasReminderFieldKey).value =
                                      true;
                                case NotificationPermissionResult
                                    .permanentlyDenied:
                                  await NotificationPermissionDeniedModal.show();
                                case NotificationPermissionResult.denied:
                                  break;
                              }
                            } else {
                              _form.control(hasReminderFieldKey).value = false;
                            }
                          },
                        ),
                      ],
                    ),
                    if (hasReminder) _buildReminderTimePicker(),
                  ],
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildReminderTimePicker() {
    final minuteOfDay =
        _form.control(reminderMinuteOfDayFieldKey).value as int? ?? 1200;
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    final timeOfDay = TimeOfDay(hour: hour, minute: minute);

    return InkWell(
      onTap: () async {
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
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.md),
              child: AppText.body('Reminder Time', boldText: true),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: AppText.body(
              timeOfDay.format(context),
              colorType: AppColorType.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHabitTimingSection(
    HabitModificationBlocState state, {
    required bool isOffline,
  }) {
    return Opacity(
      opacity: isOffline ? 0.4 : 1.0,
      child: IgnorePointer(
        ignoring: isOffline,
        child: Column(
          children: [
            _buildTimingSectionHeader(),
            const SizedBox(height: AppSpacing.sm),
            ReactiveValueListenableBuilder<bool>(
              formControlName: hasEndDateFieldKey,
              builder: (context, hasEndDateControl, child) {
                final hasEndDate = hasEndDateControl.value ?? false;
                return ReactiveValueListenableBuilder<bool>(
                  formControlName: isBadHabitFieldKey,
                  builder: (context, isBadHabitControl, child) {
                    final isBadHabit = isBadHabitControl.value ?? false;
                    return AppContainerDivided(
                      items: [
                        // Hide repetition selector for bad habits
                        if (!isBadHabit ||
                            state.existingHabit != null ||
                            widget.isEditingPublishedHabit)
                          ReactiveValueListenableBuilder<
                            ShowHabitIntervalType?
                          >(
                            formControlName: repetitionIntervalTypeFieldKey,
                            builder: (context, control, child) {
                              final intervalType = control.value;
                              return Align(
                                child: AppButton.fakeInput(
                                  text: intervalType != null
                                      ? DateNamerService.constructSelectedIntervalText(
                                          intervalType,
                                          _form
                                                      .control(
                                                        repetitionDaysFieldKey,
                                                      )
                                                      .value
                                                  as List<int>? ??
                                              [],
                                        )
                                      : 'Select interval',
                                  onPressed: () async {
                                    final result =
                                        await HabitRepetitionSetupRoute(
                                          intervalType:
                                              intervalType ??
                                              ShowHabitIntervalType.daily,
                                          selectedDays:
                                              _form
                                                      .control(
                                                        repetitionDaysFieldKey,
                                                      )
                                                      .value
                                                  as List<int>? ??
                                              [],
                                        ).push<HabitRepetitionResult>(context);

                                    if (result == null) {
                                      return;
                                    }

                                    _form
                                        .control(repetitionIntervalTypeFieldKey)
                                        .value = result
                                        .intervalType;

                                    _form
                                            .control(repetitionDaysFieldKey)
                                            .value =
                                        result.selectedDays;
                                  },
                                ),
                              );
                            },
                          ),
                        if (state.existingHabit == null &&
                            !widget.isEditingPublishedHabit) ...[
                          ReactiveValueListenableBuilder<DateTime?>(
                            formControlName: startDateFieldKey,
                            builder: (context, control, child) {
                              final startDate = control.value;
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: AppSpacing.md,
                                      ),
                                      child: AppText.body(
                                        'Start date',
                                        boldText: true,
                                      ),
                                    ),
                                  ),

                                  Flexible(
                                    child: AppButton.fakeInput(
                                      text: startDate != null
                                          ? startDate.toReadableNumberDate()
                                          : 'Select date',
                                      onPressed: () async {
                                        final date =
                                            await DatePickerService.selectDate(
                                              context,
                                              helpText: 'Select start date',
                                              initialDate:
                                                  startDate ??
                                                  MockableDate.localNow(),
                                              firstDate: DateTime(2000),
                                              lastDate: DateTime(2100),
                                            );
                                        if (date != null) {
                                          _form
                                                  .control(startDateFieldKey)
                                                  .value =
                                              date;
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],

                        if (!widget.isEditingPublishedHabit) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    left: AppSpacing.md,
                                  ),
                                  child: AppText.body(
                                    'Has end date',
                                    boldText: true,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              ReactiveAppSwitch(
                                formControlName: hasEndDateFieldKey,
                              ),
                            ],
                          ),
                          if (hasEndDate)
                            ReactiveValueListenableBuilder<DateTime?>(
                              formControlName: endDateFieldKey,
                              builder: (context, control, child) {
                                final endDate = control.value;
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: AppSpacing.md,
                                        ),
                                        child: AppText.body(
                                          'End date',
                                          boldText: true,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: AppButton.fakeInput(
                                        text: endDate != null
                                            ? endDate.toReadableNumberDate()
                                            : 'Select date',
                                        onPressed: () async {
                                          final date =
                                              await DatePickerService.selectDate(
                                                context,
                                                helpText: 'Select end date',
                                                initialDate:
                                                    endDate ??
                                                    MockableDate.localNow(),
                                                firstDate:
                                                    MockableDate.localNow(),
                                                lastDate: DateTime(2100),
                                              );
                                          if (date != null) {
                                            _form
                                                    .control(endDateFieldKey)
                                                    .value =
                                                date;
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                        ],
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletionGoalSection(
    HabitModificationBlocState state, {
    required bool isOffline,
  }) {
    return Opacity(
      opacity: isOffline ? 0.5 : 1.0,
      child: IgnorePointer(
        ignoring: isOffline,
        child: ReactiveValueListenableBuilder<bool>(
          formControlName: isBadHabitFieldKey,
          builder: (context, isBadHabitControl, child) {
            final isBadHabit = isBadHabitControl.value ?? false;

            return Column(
              children: [
                _buildGoalSectionHeader(isBadHabit: isBadHabit),

                AppContainer(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Row(
                    children: [
                      // Hide goal number input for bad habits
                      if (!isBadHabit)
                        Flexible(
                          child: ReactiveAppNumberInput(
                            formControlName: amountFieldKey,
                            showIncrementDecrementButtons: false,
                            labelText: '0',
                            showErrorText: false,
                          ),
                        ),

                      if (!isBadHabit) const SizedBox(width: AppSpacing.sm),
                      Flexible(
                        flex: 2,
                        child: HabitUnitSelector(
                          formControlName: unitFieldKey,
                          showErrorText: false,
                          // Lock unit when editing a published habit - unit cannot be changed
                          onlyAllowedUnit: widget.isEditingPublishedHabit
                              ? state.connectedPremadeHabit?.habitUnit
                              : null,
                        ),
                      ),
                      // Hide "per" and interval dropdown for bad habits
                      if (!isBadHabit) ...[
                        const SizedBox(width: 10),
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
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (!isBadHabit) ...[
                  const SizedBox(height: AppSpacing.sm),
                  ReactiveFormConsumer(
                    builder: (context, form, child) =>
                        _buildProjectionText(form),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProjectionText(AbstractControl<dynamic> form) {
    final amount = _form.control(amountFieldKey).value as int? ?? 0;
    final intervalType =
        _form.control(intervalFieldKey).value as GoalIntervalType? ??
        GoalIntervalType.perDay;
    final showHabitIntervalType =
        _form.control(repetitionIntervalTypeFieldKey).value
            as ShowHabitIntervalType? ??
        ShowHabitIntervalType.daily;
    final selectedDays =
        _form.control(repetitionDaysFieldKey).value as List<int>? ?? [];
    final unit = _form.control(unitFieldKey).value as HabitUnit?;

    if (unit == null) {
      return const SizedBox.shrink();
    }

    final projections =
        HabitProjectionCalculationService.calculateAllProjections(
          goalValue: amount,
          intervalType: intervalType,
          showHabitIntervalType: showHabitIntervalType,
          selectedDays: selectedDays,
        );

    String format(double value) =>
        value.roundToDouble().toDisplayStringWithUnit(
          unit.name,
          showUnit: true,
          unitId: unit.id,
        );

    final entries = <(String, double)>[
      if (intervalType != GoalIntervalType.perWeek)
        ('per week', projections.perWeek),
      if (intervalType != GoalIntervalType.perMonth)
        ('per month', projections.perMonth),
      ('per year', projections.perYear),
    ];

    final parts = entries
        .map((entry) => '${format(entry.$2)} ${entry.$1}')
        .join(' or ');

    return AppText.medium(
      'That is approximately $parts',
      colorType: AppColorType.textDark,
    );
  }

  Widget _buildTimingSectionHeader() {
    return const AppSectionHeader(
      title: 'Habit timing',
      icon: Icons.calendar_today_rounded,
    );
  }

  Widget _buildHabitCategoryHeader({required bool isBadHabit}) {
    return AppSectionHeader(
      title: isBadHabit
          ? 'Habit Category and Demon'
          : 'Habit Category and Class',
      icon: Icons.category_rounded,
    );
  }

  Widget _buildGoalSectionHeader({required bool isBadHabit}) {
    return AppSectionHeader(
      title: isBadHabit ? 'Habit unit' : 'Completion Goal',
      icon: Icons.filter_center_focus_rounded,
      leadingAction: AppButton.text(
        icon: Icons.add_rounded,
        iconColor: AppColorType.textLight,
        overlayColor: AppColorType.containerDecoration,
        text: 'Add custom unit',
        onPressed: () {
          const CreateHabitUnitRoute().push<void>(context);
        },
        textColor: AppColorType.textLight,
        smallText: true,
      ),
    );
  }

  Widget _buildHabitIconSelector() {
    return ReactiveValueListenableBuilder<HabitIconKey?>(
      formControlName: iconFieldKey,
      builder: (context, control, child) {
        final selectedIcon = control.value;
        return AppContainer(
          onTap: () async {
            final result = await SearchIconRoute(
              currentIcon: selectedIcon,
            ).push<HabitIconKey>(context);
            if (result != null) {
              _form.control(iconFieldKey).value = result;
            }
          },
          child: Row(
            children: [
              Expanded(
                child: AppContainer(
                  backgroundColor: AppColorType.transparent,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.body(
                        'Select habit Icon',
                        boldText: true,
                        noPadding: true,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      AppText.body(
                        'This icon will be shown in the habit list and in the notifications',
                        colorType: AppColorType.textDark,
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: AppContainer(
                  backgroundColor: AppColorType.inputColor,
                  height: 80,
                  width: 80,
                  child: Center(
                    child: AppIcon(
                      icon: HabitIconService.getIconData(selectedIcon!),
                      size: 50,
                      color: AppColorType.ternary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDescField() {
    return ReactiveAppTextField(
      formControlName: descFieldKey,
      labelText: 'Habit description',
      customFillColorType: AppColorType.containerDark,
      minLines: 2,
      showFocusBorder: false,
    );
  }

  Widget _buildNameField() {
    return ReactiveAppTextField(
      formControlName: nameFieldKey,
      validationMessages: {ValidationMessage.required: (_) => 'Required'},
      labelText: 'Habit name',
      isTitle: true,
      customFillColorType: AppColorType.containerDark,
      showErrorText: false,
    );
  }

  List<Widget> _buildAppbarActions(
    BuildContext context,
    HabitModificationBlocState state,
  ) {
    return [
      // We cant use FormConsumer as appbar actions is outside of the form
      // widget tree context
      Padding(
        padding: const EdgeInsets.only(right: AppSpacing.md),
        child: StreamBuilder<ControlStatus>(
          stream: _form.statusChanged,
          initialData: _form.status,
          builder: (context, snapshot) {
            final isFormValid = _form.valid;
            return AppIconButton(
              iconColor: AppColorType.primary,
              icon: Icons.check_rounded,
              disabled: !isFormValid,
              backgroundColor: AppColorType.transparent,
              onPressed: () {
                _submitForm(state);
              },
            );
          },
        ),
      ),
    ];
  }
}
