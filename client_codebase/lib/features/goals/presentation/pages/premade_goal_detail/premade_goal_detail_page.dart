import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/date_picker_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/clone_premade_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_settings_update_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope/features/goals/presentation/extensions/goal_category_type_extensions.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/mixins/celebration_navigation_mixin.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/delete_goal_flow.dart';
import 'package:scope/features/goals/presentation/pages/premade_goal_detail/bloc/premade_goal_detail_bloc.dart';
import 'package:scope/features/goals/presentation/widgets/quest_begins_overlay.dart';
import 'package:scope/features/goals/presentation/widgets/retrospection_reminders_section.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class PremadeGoalDetailPage extends StatefulWidget {
  const PremadeGoalDetailPage({
    required this.premadeGoalId,
    super.key,
  });

  final String premadeGoalId;

  @override
  State<PremadeGoalDetailPage> createState() => _PremadeGoalDetailPageState();
}

class _PremadeGoalDetailPageState extends State<PremadeGoalDetailPage>
    with CelebrationNavigationMixin {
  late final FormGroup _form;
  bool _formSeeded = false;

  static const String _startDateFieldKey = 'start_date';

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _startDateFieldKey: FormControl<DateTime>(
        value: MockableDate.localNow().getStartOfDay(),
        validators: [Validators.required],
      ),
      RetrospectionRemindersSection.weeklyEnabledKey: FormControl<bool>(
        value: false,
      ),
      RetrospectionRemindersSection.monthlyEnabledKey: FormControl<bool>(
        value: false,
      ),
      RetrospectionRemindersSection.reminderMinuteOfDayKey: FormControl<int>(
        value: defaultRetrospectionReminderMinuteOfDay,
      ),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _seedFormFromExistingGoal(Goal goal) {
    if (_formSeeded) return;
    _formSeeded = true;
    _form.control(RetrospectionRemindersSection.weeklyEnabledKey).value =
        goal.weeklyRetrospectionEnabled;
    _form.control(RetrospectionRemindersSection.monthlyEnabledKey).value =
        goal.monthlyRetrospectionEnabled;
    _form.control(RetrospectionRemindersSection.reminderMinuteOfDayKey).value =
        goal.reflectionReminderMinuteOfDay ??
        defaultRetrospectionReminderMinuteOfDay;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (blocContext) => getIt<PremadeGoalDetailBloc>()
        ..add(
          PremadeGoalDetailBlocEvent.loadPremadeGoal(widget.premadeGoalId),
        ),
      child: MultiBlocListener(
        listeners: [
          // seed form when editing an existing clone
          BlocListener<PremadeGoalDetailBloc, PremadeGoalDetailBlocState>(
            listenWhen: (previous, current) =>
                current.existingGoal != null && !_formSeeded,
            listener: (context, state) {
              _seedFormFromExistingGoal(state.existingGoal!);
            },
          ),
          BlocListener<PremadeGoalDetailBloc, PremadeGoalDetailBlocState>(
            listenWhen: (previous, current) =>
                previous.createdGoalId != current.createdGoalId &&
                current.createdGoalId != null,
            listener: (context, state) {
              showCelebrationThenNavigate(state.createdGoalId!);
            },
          ),
          BlocListener<GoalBloc, GoalBlocState>(
            listenWhen: (previous, current) =>
                pendingGoalNavigation != null &&
                current.allGoals.findById(pendingGoalNavigation!) != null,
            listener: (context, state) {
              navigatePendingGoalIfReady();
            },
          ),
        ],
        child: BlocBuilder<PremadeGoalDetailBloc, PremadeGoalDetailBlocState>(
          builder: (context, state) {
            return PageRoot(
              title: 'Premade Journey',
              smallAppBar: true,
              includePadding: false,
              body: Stack(
                children: [
                  AnimatedOpacity(
                    opacity: showCelebration ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 400),
                    child: _buildPageBlocStateTree(state, context),
                  ),
                  if (showCelebration)
                    QuestBeginsOverlay(
                      goalName: state.premadeGoal?.name ?? '',
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPageBlocStateTree(
    PremadeGoalDetailBlocState state,
    BuildContext context,
  ) {
    switch (state.status) {
      case PremadeGoalDetailBlocStatus.initial:
      case PremadeGoalDetailBlocStatus.loading:
        return const Center(
          child: AppLoader(loadingMessage: 'Loading premade goal...'),
        );
      case PremadeGoalDetailBlocStatus.error:
        return Center(
          child: TryAgainPlaceholder(
            message: 'Error loading premade goal',
            onTryAgain: () {
              context.read<PremadeGoalDetailBloc>().add(
                PremadeGoalDetailBlocEvent.loadPremadeGoal(
                  widget.premadeGoalId,
                ),
              );
            },
          ),
        );
      case PremadeGoalDetailBlocStatus.loaded:
      case PremadeGoalDetailBlocStatus.cloning:
        return _buildDetailBody(state, context);
    }
  }

  Widget _buildDetailBody(
    PremadeGoalDetailBlocState state,
    BuildContext context,
  ) {
    final premadeGoal = state.premadeGoal!;
    final existingGoal = state.existingGoal;
    final isEditMode = existingGoal != null;
    final showMonthly = premadeGoal.durationInMonths > 0;

    return ReactiveForm(
      formGroup: _form,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (premadeGoal.imagePath != null)
              _buildHeroImage(premadeGoal.imagePath!),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.md),

                  _buildInfoChips(premadeGoal),
                  const SizedBox(height: AppSpacing.smx),

                  AppText.heading(premadeGoal.name),
                  if (premadeGoal.description.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xs),
                    AppText.body(
                      premadeGoal.description,
                      colorType: AppColorType.textLight,
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),

                  _buildGoalDetailsCard(premadeGoal),
                  const SizedBox(height: AppSpacing.lg),

                  if (!isEditMode) ...[
                    _buildStartDatePicker(context),
                    const SizedBox(height: AppSpacing.lg),
                  ],

                  RetrospectionRemindersSection(
                    form: _form,
                    showMonthly: showMonthly,
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  if (!isEditMode && premadeGoal.subGoals.isNotEmpty) ...[
                    _buildSubGoalsPreview(premadeGoal),
                    const SizedBox(height: AppSpacing.lg),
                  ],

                  if (isEditMode)
                    _buildEditModeButtons(existingGoal, context)
                  else
                    _buildCloneButton(state, context),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroImage(String assetPath) {
    return FadingEdge(
      isVertical: true,
      fadeStart: false,
      fadeFraction: 0.5,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AppImage.asset(
            assetPath: assetPath,
            width: constraints.maxWidth,
            fit: BoxFit.fitWidth,
          );
        },
      ),
    );
  }

  Widget _buildInfoChips(PremadeGoal premadeGoal) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: [
        _buildTopChip(premadeGoal.categoryType.displayName),
        if (premadeGoal.numberOfUsers > 0)
          _buildTopChip(
            '${premadeGoal.numberOfUsers} user${premadeGoal.numberOfUsers == 1 ? '' : 's'} following',
          ),
      ],
    );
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

  Widget _buildGoalDetailsCard(PremadeGoal premadeGoal) {
    final durationText = _formatDuration(premadeGoal);
    final subGoalCount = premadeGoal.totalSubGoalCount;

    return AppContainerDivided(
      items: [
        _buildDetailRow(
          icon: Icons.signal_cellular_alt_rounded,
          label: 'Difficulty',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(4, (index) {
              final isActive = index < premadeGoal.difficulty;
              return Padding(
                padding: const EdgeInsets.only(right: AppSpacing.xxs),
                child: AppIcon(
                  icon: Icons.star_rounded,
                  size: 22,
                  color: isActive
                      ? AppColorType.ternary
                      : AppColorType.textDark,
                ),
              );
            }),
          ),
        ),
        _buildDetailRow(
          icon: Icons.schedule_rounded,
          label: 'Expected Duration',
          trailing: AppText.body(
            durationText,
            colorType: AppColorType.textLight,
          ),
        ),
        if (subGoalCount > 0)
          _buildDetailRow(
            icon: Icons.flag_rounded,
            label: 'Milestones',
            trailing: AppText.body(
              '$subGoalCount',
              colorType: AppColorType.textLight,
            ),
          ),
      ],
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(icon: icon, size: 18, color: AppColorType.primary),
              const SizedBox(width: AppSpacing.sm),
              AppText.body(label, boldText: true),
            ],
          ),
          trailing,
        ],
      ),
    );
  }

  String _formatDuration(PremadeGoal premadeGoal) {
    final int count;
    final TimePeriodType periodType;

    if (premadeGoal.isContainer && premadeGoal.subGoals.isNotEmpty) {
      count = premadeGoal.subGoals.length;
      periodType = premadeGoal.subGoals.first.timePeriodType;
    } else {
      count = 1;
      periodType = premadeGoal.timePeriodType;
    }

    final periodName = getTimePeriodName(periodType);
    return '$count $periodName${count != 1 ? 's' : ''}';
  }

  Widget _buildStartDatePicker(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(
          title: 'Start Date',
          icon: Icons.calendar_today_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainerDivided(
          compact: true,
          items: [
            ReactiveValueListenableBuilder<DateTime?>(
              formControlName: _startDateFieldKey,
              builder: (context, control, child) {
                final startDate = control.value;
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: AppText.body(
                          'Goal starts on',
                          colorType: AppColorType.textLight,
                        ),
                      ),
                      Flexible(
                        child: AppButton.fakeInput(
                          text: startDate != null
                              ? startDate.toReadableNumberDate()
                              : 'Today (default)',
                          onPressed: () async {
                            final date = await DatePickerService.selectDate(
                              context,
                              helpText: 'Select start date',
                              initialDate: startDate ?? MockableDate.localNow(),
                              firstDate: MockableDate.localNow()
                                  .getStartOfDay(),
                              lastDate: DateTime(2100),
                            );
                            if (date != null) {
                              control.value = date;
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSubGoalsPreview(PremadeGoal premadeGoal) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(
          title: 'Core Sections',
          icon: Icons.flag_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        for (var i = 0; i < premadeGoal.subGoals.length; i++)
          _SubGoalPreviewCard(
            subGoal: premadeGoal.subGoals[i],
            ordinalLabel:
                '${premadeGoal.subGoals[i].timePeriodType.displayName}'
                ' ${i + 1}',
          ),
      ],
    );
  }

  Widget _buildEditModeButtons(Goal existingGoal, BuildContext context) {
    return ReactiveFormConsumer(
      builder: (context, formGroup, _) {
        final hasChanges = _hasRetrospectionChanges(formGroup, existingGoal);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppButton.largePrimary(
              text: 'Save',
              icon: Icons.check_rounded,
              fullWidth: true,
              tallButton: true,
              disabled: !hasChanges,
              onPressed: () => _onSaveSettings(context, existingGoal),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton.text(
              text: 'Delete goal',
              textColor: AppColorType.errorLight,
              boldText: true,
              onPressed: () => unawaited(
                confirmAndDeleteGoal(
                  context,
                  existingGoal,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  bool _hasRetrospectionChanges(FormGroup formGroup, Goal existingGoal) {
    final weeklyEnabled =
        formGroup.control(RetrospectionRemindersSection.weeklyEnabledKey).value
            as bool? ??
        false;
    final monthlyEnabled =
        formGroup.control(RetrospectionRemindersSection.monthlyEnabledKey).value
            as bool? ??
        false;
    final reminderMinuteOfDay =
        formGroup
                .control(RetrospectionRemindersSection.reminderMinuteOfDayKey)
                .value
            as int? ??
        defaultRetrospectionReminderMinuteOfDay;

    final existingReminderMinuteOfDay =
        existingGoal.reflectionReminderMinuteOfDay ??
        defaultRetrospectionReminderMinuteOfDay;

    return weeklyEnabled != existingGoal.weeklyRetrospectionEnabled ||
        monthlyEnabled != existingGoal.monthlyRetrospectionEnabled ||
        reminderMinuteOfDay != existingReminderMinuteOfDay;
  }

  void _onSaveSettings(BuildContext context, Goal existingGoal) {
    final weeklyEnabled =
        _form.control(RetrospectionRemindersSection.weeklyEnabledKey).value
            as bool? ??
        false;
    final monthlyEnabled =
        _form.control(RetrospectionRemindersSection.monthlyEnabledKey).value
            as bool? ??
        false;
    final hasAnyRetrospection = weeklyEnabled || monthlyEnabled;
    final reminderMinuteOfDay =
        _form
                .control(RetrospectionRemindersSection.reminderMinuteOfDayKey)
                .value
            as int? ??
        defaultRetrospectionReminderMinuteOfDay;

    context.read<GoalBloc>().add(
      GoalBlocEvent.updateGoalSettings(
        GoalSettingsUpdateDto(
          goal: existingGoal,
          motivation: existingGoal.motivation ?? '',
          desiredOutcome: existingGoal.desiredOutcome ?? '',
          weeklyRetrospectionEnabled: weeklyEnabled,
          monthlyRetrospectionEnabled: monthlyEnabled,
          reflectionReminderMinuteOfDay: hasAnyRetrospection
              ? reminderMinuteOfDay
              : null,
        ),
      ),
    );

    context.pop();
  }

  Widget _buildCloneButton(
    PremadeGoalDetailBlocState state,
    BuildContext context,
  ) {
    final isCloning = state.status == PremadeGoalDetailBlocStatus.cloning;

    return AppButton.largePrimary(
      text: isCloning ? 'Cloning...' : 'Clone this Goal',
      icon: isCloning ? Icons.hourglass_empty_rounded : Icons.add_rounded,
      fullWidth: true,
      tallButton: true,
      disabled: isCloning,
      onPressed: () => _onCloneGoal(context),
    );
  }

  void _onCloneGoal(BuildContext context) {
    _form.markAllAsTouched();

    if (!_form.valid) {
      return;
    }

    final bloc = context.read<PremadeGoalDetailBloc>();
    final premadeGoal = bloc.state.premadeGoal;
    if (premadeGoal == null) {
      return;
    }

    final startDate = _form.control(_startDateFieldKey).value as DateTime?;
    final weeklyEnabled =
        _form.control(RetrospectionRemindersSection.weeklyEnabledKey).value
            as bool? ??
        false;
    final monthlyEnabled =
        _form.control(RetrospectionRemindersSection.monthlyEnabledKey).value
            as bool? ??
        false;
    final hasAnyRetrospection = weeklyEnabled || monthlyEnabled;
    final reminderMinuteOfDay =
        _form
                .control(RetrospectionRemindersSection.reminderMinuteOfDayKey)
                .value
            as int? ??
        defaultRetrospectionReminderMinuteOfDay;

    final dto = ClonePremadeGoalDto(
      premadeGoal: premadeGoal,
      startDate: startDate,
      weeklyRetrospectionEnabled: weeklyEnabled,
      monthlyRetrospectionEnabled: monthlyEnabled,
      reflectionReminderMinuteOfDay: hasAnyRetrospection
          ? reminderMinuteOfDay
          : null,
    );

    bloc.add(PremadeGoalDetailBlocEvent.cloneGoal(dto));
    // navigation happens in the listener above when createdGoalId fires
  }
}

class _SubGoalPreviewCard extends StatefulWidget {
  const _SubGoalPreviewCard({
    required this.subGoal,
    required this.ordinalLabel,
  });

  final PremadeGoal subGoal;
  final String ordinalLabel;

  @override
  State<_SubGoalPreviewCard> createState() => _SubGoalPreviewCardState();
}

class _SubGoalPreviewCardState extends State<_SubGoalPreviewCard> {
  bool _expanded = false;

  void _toggleExpanded() {
    setState(() {
      _expanded = !_expanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final subGoal = widget.subGoal;
    final hasDescription = subGoal.description.isNotEmpty;
    final taskCount = subGoal.hierarchicalTotalTaskCount;
    final habitCount = subGoal.totalHabitCount;
    final infocardCount = subGoal.totalInfocardCount;
    final dungeonCount = subGoal.totalDungeonCount;
    final hasAnyCounts =
        taskCount > 0 ||
        habitCount > 0 ||
        infocardCount > 0 ||
        dungeonCount > 0;
    final isExpandable = hasDescription || hasAnyCounts;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: AppContainer(
        padding: EdgeInsets.zero,
        onTap: isExpandable ? _toggleExpanded : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (subGoal.imagePath != null)
              AppImage.asset(
                assetPath: subGoal.imagePath!,
                width: double.infinity,
                height: 150,
                fit: BoxFit.cover,
                roundTL: true,
                roundTR: true,
              ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.smx),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.small(
                    widget.ordinalLabel,
                    colorType: AppColorType.textLight,
                    boldText: true,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppText.body(
                    subGoal.name,
                    boldText: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Row(
                    children: [
                      AppText.small(
                        'Difficulty',
                        colorType: AppColorType.textLight,
                        boldText: true,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      ...List.generate(4, (index) {
                        final isActive = index < subGoal.difficulty;
                        return Padding(
                          padding: const EdgeInsets.only(
                            right: AppSpacing.xxs,
                          ),
                          child: AppIcon(
                            icon: Icons.star_rounded,
                            size: 14,
                            color: isActive
                                ? AppColorType.ternary
                                : AppColorType.textDark,
                          ),
                        );
                      }),
                    ],
                  ),
                  if (hasDescription) ...[
                    const SizedBox(height: AppSpacing.xs),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 200),
                      alignment: Alignment.topLeft,
                      child: AppText.small(
                        subGoal.description,
                        colorType: AppColorType.textLight,
                        maxLines: _expanded ? null : 2,
                        overflow: _expanded
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                  if (_expanded && hasAnyCounts) ...[
                    const SizedBox(height: AppSpacing.smx),
                    _buildCountsRow(
                      taskCount: taskCount,
                      habitCount: habitCount,
                      infocardCount: infocardCount,
                      dungeonCount: dungeonCount,
                    ),
                  ],
                  if (isExpandable) ...[
                    const SizedBox(height: AppSpacing.md),
                    _buildExpandToggle(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountsRow({
    required int taskCount,
    required int habitCount,
    required int infocardCount,
    required int dungeonCount,
  }) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.xs,
      children: [
        if (taskCount > 0)
          _SubGoalCountChip(
            icon: Icons.task_alt_rounded,
            label: '$taskCount task${taskCount != 1 ? 's' : ''}',
          ),
        if (habitCount > 0)
          _SubGoalCountChip(
            icon: Icons.repeat_rounded,
            label: '$habitCount habit${habitCount != 1 ? 's' : ''}',
          ),
        if (infocardCount > 0)
          _SubGoalCountChip(
            icon: Icons.info_outline_rounded,
            label: '$infocardCount infocard${infocardCount != 1 ? 's' : ''}',
          ),
        if (dungeonCount > 0)
          _SubGoalCountChip(
            icon: Icons.castle_rounded,
            label: '$dungeonCount dungeon${dungeonCount != 1 ? 's' : ''}',
          ),
      ],
    );
  }

  Widget _buildExpandToggle() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppText.small(
          _expanded ? 'Show less' : 'Show more',
          colorType: AppColorType.primary,
          boldText: true,
        ),
        const SizedBox(width: AppSpacing.xxs),
        AnimatedRotation(
          turns: _expanded ? 0.5 : 0,
          duration: const Duration(milliseconds: 200),
          child: const AppIcon(
            icon: Icons.expand_more_rounded,
            size: 16,
            color: AppColorType.primary,
          ),
        ),
      ],
    );
  }
}

class _SubGoalCountChip extends StatelessWidget {
  const _SubGoalCountChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(icon: icon, size: 14, color: AppColorType.secondary),
        const SizedBox(width: AppSpacing.xs),
        AppText.small(
          label,
          colorType: AppColorType.textLight,
        ),
      ],
    );
  }
}
