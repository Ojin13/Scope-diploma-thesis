import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class HabitRepetitionResult {
  HabitRepetitionResult({
    required this.intervalType,
    required this.selectedDays,
  });
  final ShowHabitIntervalType intervalType;
  final List<int> selectedDays;
}

class HabitRepetitionSetupPage extends StatefulWidget {
  const HabitRepetitionSetupPage({
    required this.intervalType,
    required this.selectedDays,
    super.key,
  });

  final ShowHabitIntervalType intervalType;
  final List<int> selectedDays;

  @override
  State<HabitRepetitionSetupPage> createState() =>
      _HabitRepetitionSetupPageState();
}

class _HabitRepetitionSetupPageState extends State<HabitRepetitionSetupPage> {
  late final FormGroup _form;

  final String intervalTypeFieldKey = 'intervalTypeField';
  final String selectedWeekDaysFieldKey = 'selectedWeekDaysField';
  final String selectedMonthDaysFieldKey = 'selectedMonthDaysField';

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      intervalTypeFieldKey: FormControl<ShowHabitIntervalType>(
        value: widget.intervalType,
      ),
      selectedWeekDaysFieldKey: FormControl<List<int>>(
        value: widget.intervalType == ShowHabitIntervalType.daily
            ? widget.selectedDays
            : [],
      ),
      selectedMonthDaysFieldKey: FormControl<List<int>>(
        value: widget.intervalType == ShowHabitIntervalType.monthly
            ? widget.selectedDays
            : [],
      ),
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: PageRoot(
        title: 'Habit Repetition',
        showCancelIcon: true,
        actions: _buildAppbarActions(context),
        body: Container(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildContainer() {
    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        children: [
          ReactiveAppDropdownSelect(
            formControlName: intervalTypeFieldKey,
            hintText: 'Select Interval Type',
            items: [
              SelectItem<ShowHabitIntervalType>(
                value: ShowHabitIntervalType.daily,
                label: 'Show on selected days in week',
              ),
              SelectItem<ShowHabitIntervalType>(
                value: ShowHabitIntervalType.monthly,
                label: 'Show on selected days in month',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _buildDaySelector(),
          const SizedBox(height: AppSpacing.xl),
          ReactiveValueListenableBuilder<ShowHabitIntervalType>(
            formControlName: intervalTypeFieldKey,
            builder: (context, intervalControl, child) {
              final intervalType = intervalControl.value;
              final fieldKey = intervalType == ShowHabitIntervalType.daily
                  ? selectedWeekDaysFieldKey
                  : selectedMonthDaysFieldKey;

              return ReactiveValueListenableBuilder<List<int>>(
                formControlName: fieldKey,
                builder: (context, daysControl, child) {
                  final selectedDays = daysControl.value ?? [];
                  final isDisabled = selectedDays.isEmpty;

                  return AppButton.largePrimary(
                    text: 'Confirm',
                    fullWidth: true,
                    disabled: isDisabled,
                    onPressed: () {
                      final result = HabitRepetitionResult(
                        intervalType: intervalType!,
                        selectedDays: selectedDays,
                      );

                      context.pop<HabitRepetitionResult>(result);
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDaySelector() {
    return ReactiveValueListenableBuilder<ShowHabitIntervalType>(
      formControlName: intervalTypeFieldKey,
      builder: (context, intervalControl, child) {
        final intervalType = intervalControl.value;

        return Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: AppSpacing.xxs),
                child: AppText.small(
                  colorType: AppColorType.textLight,
                  _form.control(intervalTypeFieldKey).value ==
                          ShowHabitIntervalType.daily
                      ? 'Select days in week'
                      : 'Select days in month',
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            if (intervalType == ShowHabitIntervalType.daily) ...[
              ReactiveValueListenableBuilder<List<int>>(
                formControlName: selectedWeekDaysFieldKey,
                builder: (context, selectedDaysControl, child) {
                  final selectedDays = selectedDaysControl.value ?? [];
                  return _buildWeekDaySelector(selectedDays);
                },
              ),
            ] else if (intervalType == ShowHabitIntervalType.monthly) ...[
              ReactiveValueListenableBuilder<List<int>>(
                formControlName: selectedMonthDaysFieldKey,
                builder: (context, selectedDaysControl, child) {
                  final selectedDays = selectedDaysControl.value ?? [];
                  return _buildMonthDaySelector(selectedDays);
                },
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildWeekDaySelector(List<int> selectedDays) {
    final daysOfWeek = [
      {'value': 1, 'label': 'Mo'},
      {'value': 2, 'label': 'Tu'},
      {'value': 3, 'label': 'We'},
      {'value': 4, 'label': 'Th'},
      {'value': 5, 'label': 'Fr'},
      {'value': 6, 'label': 'Sa'},
      {'value': 7, 'label': 'Su'},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: daysOfWeek.map((day) {
        final dayValue = day['value'];
        final isSelected = selectedDays.contains(dayValue);

        return _buildDayButton(
          label: day['label']! as String,
          isSelected: isSelected,
          onTap: () => _toggleDaySelection(
            dayValue! as int,
            selectedDays,
            selectedWeekDaysFieldKey,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMonthDaySelector(List<int> selectedDays) {
    final daysInMonth = List.generate(31, (index) => index + 1);
    const itemsPerRow = 7;
    final remainingItems = daysInMonth.length % itemsPerRow;
    final spacersNeeded = remainingItems > 0 ? itemsPerRow - remainingItems : 0;

    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        runSpacing: AppSpacing.sm,
        children: [
          ...daysInMonth.map((day) {
            final isSelected = selectedDays.contains(day);

            return _buildDayButton(
              label: day.toString(),
              isSelected: isSelected,
              onTap: () => _toggleDaySelection(
                day,
                selectedDays,
                selectedMonthDaysFieldKey,
              ),
            );
          }),
          // Add invisible spacers to fill the last row to prevent
          // uneven alignment
          ...List.generate(
            spacersNeeded,
            (index) => const SizedBox(width: 48, height: 48),
          ),
        ],
      ),
    );
  }

  Widget _buildDayButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AppContainer(
        backgroundColor: AppColorType.inputColor,
        width: 48,
        height: 48,
        showBorder: true,
        borderWidth: 2,
        borderColor: isSelected
            ? AppColorType.primary
            : AppColorType.inputColor,
        child: Center(
          child: AppText.medium(
            label,
            colorType: isSelected
                ? AppColorType.textPrimary
                : AppColorType.textLight,
            boldText: true,
          ),
        ),
      ),
    );
  }

  void _toggleDaySelection(
    int day,
    List<int> currentSelectedDays,
    String fieldKey,
  ) {
    if (currentSelectedDays.contains(day)) {
      currentSelectedDays.remove(day);
    } else {
      currentSelectedDays.add(day);
    }
    _form.control(fieldKey).value = List<int>.from(currentSelectedDays);
  }

  Widget _buildBody() {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        _buildContainer(),
      ],
    );
  }

  List<Widget> _buildAppbarActions(BuildContext context) {
    return [
      ReactiveValueListenableBuilder<ShowHabitIntervalType>(
        formControlName: intervalTypeFieldKey,
        builder: (context, intervalControl, child) {
          final intervalType = intervalControl.value;
          final fieldKey = intervalType == ShowHabitIntervalType.daily
              ? selectedWeekDaysFieldKey
              : selectedMonthDaysFieldKey;

          return ReactiveValueListenableBuilder<List<int>>(
            formControlName: fieldKey,
            builder: (context, daysControl, child) {
              final selectedDays = daysControl.value ?? [];
              final isDisabled = selectedDays.isEmpty;

              return AppIconButton(
                iconColor: AppColorType.primary,
                icon: Icons.check_rounded,
                disabled: isDisabled,
                onPressed: () {
                  final result = HabitRepetitionResult(
                    intervalType: intervalType!,
                    selectedDays: selectedDays,
                  );

                  context.pop<HabitRepetitionResult>(result);
                },
              );
            },
          );
        },
      ),
    ];
  }
}
