import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/presentation/pages/habit_log_list_page/bloc/habit_log_list_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/log_card/bloc/habit_log_card_cubit.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/bloc/habit_units_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/habit_unit_selector.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitLogCard extends StatefulWidget {
  const HabitLogCard({
    required this.log,
    required this.connectedHabit,
    super.key,
  });

  final HabitCompletionLog log;
  final Habit connectedHabit;

  @override
  State<HabitLogCard> createState() => _HabitLogCardState();
}

class _HabitLogCardState extends State<HabitLogCard> {
  late final FormGroup _form;

  final String amountFieldKey = 'amount_field';
  final String unitFieldKey = 'unit_field';
  final String noteFieldKey = 'note_field';

  @override
  void initState() {
    super.initState();

    _form = FormGroup({
      amountFieldKey: FormControl<int>(
        value: widget.log.logValue.toInt(),
        validators: [Validators.required, Validators.min(1)],
      ),
      unitFieldKey: FormControl<HabitUnit>(validators: [Validators.required]),
      noteFieldKey: FormControl<String>(value: widget.log.logNote),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _handleSubmit(HabitUnit selectedUnit) {
    // Mark form as touched to show all validation errors
    _form.markAllAsTouched();

    if (!_form.valid) {
      return;
    }

    context.read<HabitLogCardCubit>().updateLog(
      originalLog: widget.log,
      logValue: (_form.control(amountFieldKey).value as num).toDouble(),
      logUnit: selectedUnit,
      note: _form.control(noteFieldKey).value as String?,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitUnitsBloc, List<HabitUnit>>(
      builder: (context, units) {
        // Find the unit by ID
        final unit = units.firstWhere(
          (u) => u.id == widget.log.unitId,
          orElse: () => HabitUnit.empty(widget.log.unitId),
        );

        return BlocListener<HabitLogCardCubit, HabitLogCardState>(
          listener: (context, state) {
            state.maybeWhen(
              edit: () {
                // Reset form to current log values when entering edit mode
                _form.control(amountFieldKey).value = widget.log.logValue
                    .toInt();
                _form.control(unitFieldKey).value = unit;
                _form.control(noteFieldKey).value = widget.log.logNote;
              },
              orElse: () {},
            );
          },
          child: BlocBuilder<HabitLogCardCubit, HabitLogCardState>(
            builder: (context, state) {
              return _buildContent(context, state, unit);
            },
          ),
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    HabitLogCardState state,
    HabitUnit unit,
  ) {
    return state.when(
      view: () => _buildViewMode(context, unit),
      edit: () => _buildEditMode(context, unit),
    );
  }

  String _formatLoggedValue(HabitUnit unit) {
    if (widget.log.unitId == DefaultDbData.unitSecondId) {
      return widget.log.logValue.toReadableSecondsDuration();
    }
    return widget.log.logValue.toDisplayStringWithUnit(
      unit.name,
      showUnit: true,
      unitId: widget.log.unitId,
    );
  }

  Widget _buildTopRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.calendar_today_rounded,
              size: AppSpacing.md,
              color: AppColorType.textLight,
            ),
            const SizedBox(width: AppSpacing.sm),
            AppText.body(
              widget.log.logTime.toReadableDate(),

              colorType: AppColorType.textLight,
            ),
          ],
        ),
        AppText.medium(
          widget.log.logTime.toReadableHourMinute(),
          colorType: AppColorType.textLight,
        ),
      ],
    );
  }

  Widget _buildViewMode(BuildContext context, HabitUnit unit) {
    return AppContainer(
      margin: const EdgeInsets.only(bottom: AppSpacing.smx),
      padding: const EdgeInsets.all(AppSpacing.smx),
      backgroundColor: AppColorType.containerDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopRow(),

          const SizedBox(height: AppSpacing.smx),

          Row(
            children: [
              Expanded(
                child: AppContainer(
                  customRadius: 6,
                  padding: const EdgeInsets.all(AppSpacing.smx),
                  backgroundColor: AppColorType.inputColor,
                  child: AppText.medium(
                    'Logged ${_formatLoggedValue(unit)}',
                    boldText: true,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.smx),

          if (widget.log.gainedExperience > 0) ...[
            Row(
              children: [
                AppText.medium(
                  widget.connectedHabit.isBadHabit
                      ? 'Demon gained experience:'
                      : 'Experience for the log:',
                  colorType: AppColorType.textLight,
                ),
                const Spacer(),
                AppText.medium(
                  '+ ${widget.log.gainedExperience} EXP',
                  colorType: AppColorType.ternary,
                ),
              ],
            ),
          ],

          if (widget.log.logPrice > 0) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                AppText.medium(
                  'Price for late completion:',
                  colorType: AppColorType.textLight,
                ),
                const Spacer(),
                GoldAmount(
                  customLabel: AppText.medium(
                    '${widget.log.logPrice}',
                    colorType: AppColorType.ternary,
                  ),
                ),
              ],
            ),
          ],

          _buildGainedStatsSection(),

          if (widget.log.logNote != null && widget.log.logNote!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            const Divider(),
            Row(
              children: [
                const AppIcon(icon: Icons.notes, color: AppColorType.primary),
                const SizedBox(width: AppSpacing.xs),
                AppText.medium(
                  'Your completion note:',
                  boldText: true,
                  colorType: AppColorType.textPrimary,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            AppText.medium(
              '${widget.log.logNote}',
              colorType: AppColorType.textLight,
            ),
          ],

          const SizedBox(height: AppSpacing.lg),

          Row(
            children: [
              AppButton.smallPrimary(
                text: 'Edit log',
                icon: Icons.edit,
                iconPadding: const EdgeInsetsGeometry.only(
                  right: AppSpacing.xs,
                ),
                overlayColor: AppColorType.textDark,
                smallText: true,
                onPressed: () {
                  context.read<HabitLogCardCubit>().enterEditMode();
                },
              ),
              const SizedBox(width: AppSpacing.smx),
              AppButton.smallPrimary(
                text: 'Delete Log',
                backgroundColor: AppColorType.transparent,
                iconPadding: const EdgeInsetsGeometry.only(
                  right: AppSpacing.xs,
                ),
                textColor: AppColorType.textLight,
                showBorder: true,
                borderColor: AppColorType.textDark,
                iconColor: AppColorType.textLight,
                icon: Icons.delete_rounded,
                overlayColor: AppColorType.textDark,
                smallText: true,
                boldText: false,
                onPressed: () =>
                    _showDeleteConfirmationDialog(context, widget.log),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGainedStatsSection() {
    final entries = <({String label, String abbreviation, int value})>[
      for (final stat in [
        (
          label: 'Strength',
          abbreviation: 'STR',
          value: widget.log.gainedStrength,
        ),
        (
          label: 'Intelligence',
          abbreviation: 'INT',
          value: widget.log.gainedIntelligence,
        ),
        (label: 'Social', abbreviation: 'SOC', value: widget.log.gainedSocial),
        (
          label: 'Vitality',
          abbreviation: 'VIT',
          value: widget.log.gainedVitality,
        ),
        (
          label: 'Clarity',
          abbreviation: 'CLA',
          value: widget.log.gainedClarity,
        ),
        (
          label: 'Charisma',
          abbreviation: 'CHA',
          value: widget.log.gainedCharisma,
        ),
        (
          label: 'Willpower',
          abbreviation: 'WIL',
          value: widget.log.gainedWillpower,
        ),
      ])
        if (stat.value != null && stat.value != 0)
          (
            label: stat.label,
            abbreviation: stat.abbreviation,
            value: stat.value!,
          ),
    ];

    if (entries.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        const Divider(),
        Row(
          children: [
            AppText.medium(
              widget.connectedHabit.isBadHabit
                  ? 'Decreased stats'
                  : 'Gained stats:',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
          ],
        ),
        for (final entry in entries) ...[
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              AppText.medium(
                '${entry.label}:',
                colorType: AppColorType.textLight,
              ),
              const Spacer(),
              AppText.medium(
                '${entry.value > 0 ? '+ ' : '- '}${entry.value.abs()} ${entry.abbreviation}',
                colorType: AppColorType.ternary,
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildEditMode(BuildContext context, HabitUnit unit) {
    return AppContainer(
      margin: const EdgeInsets.only(bottom: AppSpacing.smx),
      padding: const EdgeInsets.all(AppSpacing.smx),
      backgroundColor: AppColorType.containerDark,
      child: ReactiveForm(
        formGroup: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopRow(),
            const SizedBox(height: AppSpacing.md),
            AppText.medium(
              'Edit log values:',
              boldText: true,
              colorType: AppColorType.textDark,
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: ReactiveAppNumberInput(
                    formControlName: amountFieldKey,
                    labelText: 'Amount',
                    minValue: 1,
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Amount is required',
                      ValidationMessage.min: (_) => 'Amount must be at least 1',
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: HabitUnitSelector(
                    formControlName: unitFieldKey,

                    // If the habit's unit is linked to a custom premade habit
                    // it means its a custom unit and that its the only unit allowed for
                    // that custom premade habit...
                    onlyAllowedUnit:
                        widget.connectedHabit.habitUnit.isClonedFromPremade
                        ? widget.connectedHabit.habitUnit
                        : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ReactiveAppTextField(
              formControlName: noteFieldKey,
              labelText: 'Completion note (optional)',
              minLines: 3,
            ),

            const SizedBox(height: AppSpacing.md),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AppButton.smallPrimary(
                  text: 'Cancel',
                  icon: Icons.close,
                  iconPadding: const EdgeInsets.only(right: AppSpacing.xs),
                  iconColor: AppColorType.textLight,
                  backgroundColor: AppColorType.transparent,
                  textColor: AppColorType.textLight,
                  showBorder: true,
                  borderColor: AppColorType.textDark,
                  overlayColor: AppColorType.textDark,
                  smallText: true,
                  boldText: false,
                  onPressed: () {
                    context.read<HabitLogCardCubit>().exitEditMode();
                  },
                ),
                const SizedBox(width: AppSpacing.smx),
                AppButton.smallPrimary(
                  text: 'Confirm',
                  icon: Icons.check,
                  iconPadding: const EdgeInsetsGeometry.only(
                    right: AppSpacing.xs,
                  ),
                  overlayColor: AppColorType.textDark,
                  smallText: true,
                  onPressed: () {
                    final selectedUnit =
                        _form.control(unitFieldKey).value as HabitUnit?;
                    if (selectedUnit != null) {
                      _handleSubmit(selectedUnit);
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showDeleteConfirmationDialog(
    BuildContext context,
    HabitCompletionLog log,
  ) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Delete completion log',
        content: AppText.body(
          'Are you sure you want to delete this completion log?',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () {
              context.pop(false);
            },
          ),
          AppButton.text(
            text: 'Delete',
            boldText: true,
            onPressed: () {
              context.pop(true);
            },
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      if (context.mounted) {
        context.read<HabitLogListBloc>().add(
          HabitLogListBlocEvent.deleteLog(log.id),
        );
      }
    }
  }
}
