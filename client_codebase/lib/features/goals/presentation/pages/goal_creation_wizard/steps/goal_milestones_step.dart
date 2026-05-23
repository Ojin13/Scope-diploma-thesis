import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/goals/domain/models/milestone_slot.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/bloc/goal_creation_wizard_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class GoalMilestonesStep extends StatelessWidget {
  const GoalMilestonesStep({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GoalCreationWizardBloc, GoalCreationWizardState>(
      buildWhen: (prev, curr) => prev.milestoneSlots != curr.milestoneSlots,
      builder: (context, state) {
        final allSlots = state.milestoneSlots.asMap().entries.toList();
        final activeCount = state.milestoneSlots
            .where((slot) => !slot.isRemoved)
            .length;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.heading('Milestones')
                    .animate()
                    .fade(duration: 300.ms)
                    .slideY(begin: 0.1, duration: 300.ms),
                const SizedBox(height: AppSpacing.xs),
                AppText.body(
                  'Break your goal into smaller core milestones. You can add more granular milestones for individual weeks / months / years after the goal creation. This is the most important factor for achieving your goal.',
                  colorType: AppColorType.textLight,
                ).animate().fade(delay: 100.ms, duration: 300.ms),
              ],
            ),

            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: ListView.builder(
                itemCount: allSlots.length + 1,
                itemBuilder: (context, listIndex) {
                  if (listIndex == allSlots.length) {
                    return _buildInfoNote();
                  }

                  final entry = allSlots[listIndex];
                  final originalIndex = entry.key;
                  final slot = entry.value;

                  final showHeader =
                      slot.parentPeriodLabel != null &&
                      (listIndex == 0 ||
                          allSlots[listIndex - 1].value.parentPeriodLabel !=
                              slot.parentPeriodLabel);

                  final delay = (300 + listIndex * 80).ms;

                  return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (showHeader) ...[
                            if (listIndex > 0)
                              const SizedBox(height: AppSpacing.md),
                            Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.sm,
                              ),
                              child: AppText.title(
                                slot.parentPeriodLabel,
                                colorType: AppColorType.primary,
                              ),
                            ),
                          ],
                          _MilestoneCard(
                            slot: slot,
                            originalIndex: originalIndex,
                            canRemove: !slot.isRemoved && activeCount > 1,
                            weekIndex: slot.periodType == TimePeriodType.week
                                ? listIndex + 1
                                : null,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                        ],
                      )
                      .animate()
                      .fade(delay: delay, duration: 300.ms)
                      .slideX(begin: -0.1, delay: delay, duration: 300.ms);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInfoNote() {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.sm,
        bottom: AppSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: AppIcon(
              icon: Icons.info_outline,
              size: 16,
              color: AppColorType.textLight,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: AppText.medium(
              'You can add more granular/core milestones after creating the goal.',
              colorType: AppColorType.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _MilestoneCard extends StatefulWidget {
  const _MilestoneCard({
    required this.slot,
    required this.originalIndex,
    required this.canRemove,
    this.weekIndex,
  });

  final MilestoneSlot slot;
  final int originalIndex;
  final bool canRemove;

  // one-based week number, null for non-weekly milestones
  final int? weekIndex;

  @override
  State<_MilestoneCard> createState() => _MilestoneCardState();
}

class _MilestoneCardState extends State<_MilestoneCard> {
  static const _nameKey = 'name';
  static const _descriptionKey = 'description';

  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _nameKey: FormControl<String>(value: widget.slot.customName),
      _descriptionKey: FormControl<String>(value: widget.slot.description),
    });
  }

  @override
  void didUpdateWidget(_MilestoneCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nameControl = _form.control(_nameKey) as FormControl<String>;
    final descriptionControl =
        _form.control(_descriptionKey) as FormControl<String>;

    if (oldWidget.slot.customName != widget.slot.customName &&
        nameControl.value != widget.slot.customName) {
      nameControl.value = widget.slot.customName;
    }
    if (oldWidget.slot.description != widget.slot.description &&
        descriptionControl.value != widget.slot.description) {
      descriptionControl.value = widget.slot.description;
    }
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRemoved = widget.slot.isRemoved;

    return ReactiveForm(
      formGroup: _form,
      child: Opacity(
        opacity: isRemoved ? 0.8 : 1.0,
        child: AppContainer(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const AppIcon(
                          icon: Icons.filter_center_focus_rounded,
                          color: AppColorType.primary,
                          size: AppSpacing.md,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        if (widget.weekIndex != null) ...[
                          AppText.body(
                            'Week ${widget.weekIndex}',
                            boldText: true,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: AppText.medium(
                                '(${widget.slot.periodStart.getReadableWeekRange()})',
                                colorType: AppColorType.textLight,
                                maxLines: 1,
                                overflow: TextOverflow.fade,
                                softWrap: false,
                              ),
                            ),
                          ),
                        ] else ...[
                          AppText.body(
                            widget.slot.defaultName,
                            colorType: AppColorType.textLight,
                            boldText: true,
                            bigBody: true,
                          ),
                        ],
                      ],
                    ),
                    if (!isRemoved) ...[
                      const SizedBox(height: AppSpacing.sm),

                      AppText.medium(
                        'Milestone name',
                        colorType: AppColorType.textLight,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      ReactiveAppTextField(
                        formControlName: _nameKey,
                        labelText: 'Name',
                        maxLines: 1,
                        onChange: (value) {
                          context.read<GoalCreationWizardBloc>().add(
                            GoalCreationWizardEvent.updateMilestoneName(
                              index: widget.originalIndex,
                              name: value ?? '',
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: AppSpacing.smx),

                      AppText.medium(
                        'Brief milestone description',
                        colorType: AppColorType.textLight,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      ReactiveAppTextField(
                        formControlName: _descriptionKey,
                        labelText: 'Description (optional)',
                        maxLines: 10,
                        minLines: 2,
                        onChange: (value) {
                          context.read<GoalCreationWizardBloc>().add(
                            GoalCreationWizardEvent.updateMilestoneDescription(
                              index: widget.originalIndex,
                              description: value ?? '',
                            ),
                          );
                        },
                      ),
                    ],

                    const SizedBox(height: AppSpacing.sm),

                    if (isRemoved) ...[
                      Opacity(
                        opacity: 1,
                        child: AppButton.text(
                          text: 'Add milestone',
                          fullWidth: true,
                          borderColor: AppColorType.containerDecoration,
                          showBorder: true,
                          icon: Icons.add_rounded,
                          iconColor: AppColorType.textPrimary,
                          textColor: AppColorType.textPrimary,
                          smallText: true,
                          iconPadding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.xs,
                          ),
                          onPressed: () {
                            context.read<GoalCreationWizardBloc>().add(
                              GoalCreationWizardEvent.restoreMilestone(
                                widget.originalIndex,
                              ),
                            );
                          },
                        ),
                      ),
                    ] else if (widget.canRemove) ...[
                      AppButton.text(
                        text: 'Remove this milestone',
                        fullWidth: true,
                        borderColor: AppColorType.containerDecoration,
                        showBorder: true,
                        icon: Icons.close_rounded,
                        iconColor: AppColorType.textLight,
                        textColor: AppColorType.textLight,
                        iconPadding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.xs,
                        ),
                        smallText: true,
                        onPressed: () {
                          context.read<GoalCreationWizardBloc>().add(
                            GoalCreationWizardEvent.removeMilestone(
                              widget.originalIndex,
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
