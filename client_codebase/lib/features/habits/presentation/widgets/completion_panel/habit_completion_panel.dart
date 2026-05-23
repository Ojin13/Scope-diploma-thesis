import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_timer/habit_timer_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/completion_panel/bloc/habit_completion_log_cubit.dart';
import 'package:scope/features/habits/presentation/widgets/habit_timer_pill.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/habit_unit_selector.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/counter/app_number_counter.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class HabitCompletionBottomPanel extends StatefulWidget {
  const HabitCompletionBottomPanel({
    required this.habitInTime,
    required this.selectedDate,
    super.key,
  });
  final HabitWithStatus habitInTime;
  final DateTime selectedDate;

  @override
  State<HabitCompletionBottomPanel> createState() =>
      _HabitCompletionBottomPanelState();
}

class _HabitCompletionBottomPanelState
    extends State<HabitCompletionBottomPanel> {
  late final FormGroup _form;

  final String noteFieldKey = 'note_field';
  final String amountFieldKey = 'amount_field';
  final String unitFieldKey = 'unit_field';

  @override
  void initState() {
    super.initState();

    _form = FormGroup({
      amountFieldKey: FormControl<int>(
        value: 1,
        validators: [Validators.required, Validators.min(1)],
      ),
      noteFieldKey: FormControl<String>(),
      unitFieldKey: FormControl<HabitUnit>(
        value: widget.habitInTime.habit.habitUnit,
        validators: [Validators.required],
      ),
    });

    // Initialize cubit state with selected date
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HabitCompletionLogCubit>().updateStateForDate(
        selectedDate: widget.selectedDate,
      );
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    // Mark form as touched to show all validation errors
    _form.markAllAsTouched();

    if (!_form.valid) {
      return;
    }

    context.read<HabitCompletionLogCubit>().submitCompletionLog(
      habit: widget.habitInTime.habit,
      logUnit: _form.control(unitFieldKey).value as HabitUnit,
      logValue: (_form.control(amountFieldKey).value as num).toDouble(),
      logTime: widget.selectedDate.withCurrentTime(),
      note: _form.control(noteFieldKey).value as String?,
    );

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: ReactiveForm(
        formGroup: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDateRow(),
            const SizedBox(height: AppSpacing.xs),
            _buildHabitNameWithIcon(),
            const SizedBox(height: AppSpacing.xs),
            AppText.medium(
              widget.habitInTime.habit.isBadHabit
                  ? 'Currently abstinent for ${widget.habitInTime.habit.getDaysSinceLastCompletion()} day${widget.habitInTime.habit.getDaysSinceLastCompletion() != 1 ? 's' : ''}'
                  : widget.habitInTime.habit.getFormattedPerIntervalText(),
              boldText: true,
              colorType: AppColorType.textDark,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: AppSpacing.sm),
            HabitTimerPill(habitId: widget.habitInTime.habit.id),

            _buildInputSection(),

            if (widget.selectedDate.isYesterdayOrEarlier()) ...[
              const SizedBox(height: AppSpacing.sm),
              _buildLogPriceSection(),
            ],

            const SizedBox(height: AppSpacing.sm),
            _buildNoteSection(),
            const SizedBox(height: AppSpacing.sm),
            BlocBuilder<HabitCompletionLogCubit, HabitCompletionLogCubitState>(
              builder: (context, state) {
                final canAfford =
                    !widget.selectedDate.isYesterdayOrEarlier() ||
                    state.canAfford;
                return Column(
                  children: [
                    AppButton.largePrimary(
                      text: widget.habitInTime.habit.isBadHabit
                          ? 'Add violation log'
                          : 'Add completion log',
                      onPressed: _handleSubmit,
                      disabled: !canAfford,
                      fullWidth: true,
                    ),

                    if (widget.habitInTime.habit.habitUnit.unitType ==
                        UnitType.time)
                      BlocSelector<HabitTimerBloc, HabitTimerBlocState, bool>(
                        selector: (state) =>
                            state.timerFor(widget.habitInTime.habit.id) != null,
                        builder: (context, hasActiveTimer) {
                          if (hasActiveTimer) return const SizedBox.shrink();
                          return Column(
                            children: [
                              const SizedBox(height: AppSpacing.xs),

                              AppButton.largePrimary(
                                text: 'Start timer',
                                fullWidth: true,
                                backgroundColor: AppColorType.transparent,
                                showBorder: true,
                                icon: Icons.timer_outlined,
                                iconPadding: const EdgeInsetsGeometry.only(
                                  right: AppSpacing.xs,
                                ),
                                textColor: AppColorType.primary,
                                iconColor: AppColorType.primary,
                                onPressed: () {
                                  context.pop();
                                  HabitTimerRoute(
                                    habitId: widget.habitInTime.habit.id,
                                  ).push<void>(context);
                                },
                              ),
                            ],
                          );
                        },
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogPriceSection() {
    return BlocBuilder<HabitCompletionLogCubit, HabitCompletionLogCubitState>(
      builder: (context, state) {
        return Column(
          children: [
            const SizedBox(height: AppSpacing.xs),
            AppContainer(
              padding: const EdgeInsets.all(AppSpacing.sm),
              backgroundColor: AppColorType.ternaryTransparent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppIcon(
                        icon: Icons.info_outline_rounded,
                        size: 20,
                        color: AppColorType.ternary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Flexible(
                        child: AppText.medium(
                          'Adding completion logs in the past will cost you some Gold. More days in the past means higher cost.',
                          colorType: AppColorType.ternary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                AppText.medium(
                  'Log Price:',
                  boldText: true,
                  colorType: AppColorType.textPrimary,
                ),
                const Spacer(),
                Builder(
                  builder: (context) {
                    final appColors = Theme.of(context).extension<AppColors>();
                    return GoldAmount(
                      customLabel: AppNumberCounter(
                        value: state.cost,
                        textStyle: AppTextStyles.body.copyWith(
                          fontWeight: FontWeight.bold,
                          color: state.canAfford
                              ? null
                              : appColors?.getColor(AppColorType.error),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  AppText.medium(
                    'Current balance: ',
                    colorType: AppColorType.textLight,
                  ),

                  const Spacer(),
                  GoldAmount(
                    customLabel: AppText.medium(
                      '${state.currentGold}',
                      colorType: AppColorType.textLight,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNoteSection() {
    return AppDropdown(
      dropdownTitle: 'Add log note',
      titleColor: AppColorType.textDark,
      arrowColor: AppColorType.textDark,
      initiallyExpanded: false,
      children: [
        ReactiveAppTextField(
          formControlName: noteFieldKey,
          labelText: 'Some completion note ...',
          minLines: 3,
        ),
      ],
    );
  }

  Widget _buildInputSection() {
    return Row(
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
                widget.habitInTime.habit.habitUnit.isClonedFromPremade
                ? widget.habitInTime.habit.habitUnit
                : null,
          ),
        ),
      ],
    );
  }

  Widget _buildHabitNameWithIcon() {
    return AppText.body(
      null,
      boldText: true,
      textSpan: TextSpan(
        children: [
          TextSpan(text: widget.habitInTime.habit.name),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.sm),
              child: AppIcon(
                icon: HabitIconService.getIconData(
                  widget.habitInTime.habit.habitIcon,
                ),
                color: AppColorType.ternary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText.medium(
          widget.selectedDate.toReadableDate(),
          colorType: AppColorType.primary,
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: AppText.medium(
            widget.habitInTime.habit.isBadHabit
                ? 'Bad habit'
                : widget.habitInTime.getProgressionText(),
            boldText: true,
            textAlign: TextAlign.right,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            colorType: AppColorType.textDark,
          ),
        ),
      ],
    );
  }
}
