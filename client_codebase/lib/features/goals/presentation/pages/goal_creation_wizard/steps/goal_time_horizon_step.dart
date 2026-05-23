import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/services/date_picker_service.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/bloc/goal_creation_wizard_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class GoalTimeHorizonStep extends StatefulWidget {
  const GoalTimeHorizonStep({super.key});

  @override
  State<GoalTimeHorizonStep> createState() => _GoalTimeHorizonStepState();
}

class _GoalTimeHorizonStepState extends State<GoalTimeHorizonStep>
    with AutomaticKeepAliveClientMixin {
  static const List<TimePeriodType> _periodTypes = [
    TimePeriodType.week,
    TimePeriodType.month,
    TimePeriodType.year,
  ];

  static const _periodTypeLabels = ['Weeks', 'Months', 'Years'];

  late int _selectedDurationCount;
  late int _selectedPeriodTypeIndex;
  late DateTime _startDate;
  bool _initialized = false;

  late FixedExtentScrollController _numberController;
  late FixedExtentScrollController _periodTypeController;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _selectedDurationCount = 1;
    _selectedPeriodTypeIndex = 1; // month
    _startDate = _getDefaultStartDate(TimePeriodType.month);
    _numberController = FixedExtentScrollController(
      initialItem: _selectedDurationCount - _minNumber,
    );
    _periodTypeController = FixedExtentScrollController(
      initialItem: _selectedPeriodTypeIndex,
    );

    // push defaults to the bloc so data exists even if wheels stay untouched
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_initialized) {
        _syncToBloc();
      }
    });
  }

  @override
  void dispose() {
    _numberController.dispose();
    _periodTypeController.dispose();
    super.dispose();
  }

  int get _minNumber {
    return _periodTypes[_selectedPeriodTypeIndex] == TimePeriodType.week
        ? 2
        : 1;
  }

  int get _maxNumber => 420;

  TimePeriodType get _selectedPeriodType =>
      _periodTypes[_selectedPeriodTypeIndex];

  DateTime _getDefaultStartDate(TimePeriodType periodType) {
    final now = MockableDate.localNow();
    switch (periodType) {
      case TimePeriodType.week:
        return now.getStartOfWeek();
      case TimePeriodType.month:
        return now.getStartOfMonth();
      case TimePeriodType.year:
        return DateTime(now.year);
      case TimePeriodType.day:
        return now.getStartOfDay();
    }
  }

  void _syncToBloc() {
    context.read<GoalCreationWizardBloc>().add(
      GoalCreationWizardEvent.updateTimeHorizon(
        durationCount: _selectedDurationCount,
        periodType: _selectedPeriodType,
        startDate: _startDate,
      ),
    );
  }

  void _onPeriodTypeChanged(int index) {
    setState(() {
      _selectedPeriodTypeIndex = index;
      _startDate = _getDefaultStartDate(_selectedPeriodType);

      // weeks require at least 2
      if (_selectedPeriodType == TimePeriodType.week &&
          _selectedDurationCount < 2) {
        _selectedDurationCount = 2;
      }
    });

    // minNumber depends on period type (weeks=2, others=1), so reindex
    _numberController.jumpToItem(_selectedDurationCount - _minNumber);
    _syncToBloc();
  }

  void _onDurationCountChanged(int index) {
    setState(() {
      _selectedDurationCount = index + _minNumber;
    });
    _syncToBloc();
  }

  Future<void> _pickStartDate() async {
    final selected = await DatePickerService.selectDate(
      context,
      helpText: 'Select start date',
      periodType: _selectedPeriodType,
      initialDate: _startDate,
      firstDate: _getDefaultStartDate(_selectedPeriodType),
    );

    if (selected != null) {
      setState(() {
        _startDate = selected;
      });
      _syncToBloc();
    }
  }

  String _formatStartDate() {
    switch (_selectedPeriodType) {
      case TimePeriodType.week:
        return 'Week ${_startDate.getWeekNumber()} in ${_startDate.year}:\n${_startDate.getReadableWeekRange()}';
      case TimePeriodType.month:
        return '${_startDate.getMonthName()} ${_startDate.year}';
      case TimePeriodType.year:
        return '${_startDate.year}';
      case TimePeriodType.day:
        return _startDate.toReadableDate();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocListener<GoalCreationWizardBloc, GoalCreationWizardState>(
      listenWhen: (prev, curr) => !_initialized,
      listener: (context, state) {
        if (state.startDate != null) {
          setState(() {
            _selectedDurationCount = state.durationCount;
            _selectedPeriodTypeIndex = _periodTypes.indexOf(state.periodType);
            _startDate = state.startDate!;
            _initialized = true;
          });
          _numberController.jumpToItem(
            _selectedDurationCount - _minNumber,
          );
          _periodTypeController.jumpToItem(_selectedPeriodTypeIndex);
        }
      },
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText.heading('Time Horizon')
                .animate()
                .fade(duration: 300.ms)
                .slideY(begin: 0.1, duration: 300.ms),
            const SizedBox(height: AppSpacing.xs),
            AppText.body(
              'How long will this goal take? Make sure to choose a realistic duration. Longer goals will be split into smaller milestones.',
              colorType: AppColorType.textLight,
            ).animate().fade(delay: 100.ms, duration: 300.ms),

            const SizedBox(height: AppSpacing.sm),

            SizedBox(
                  height: 180,
                  child: Row(
                    children: [
                      Expanded(
                        child: CupertinoPicker(
                          scrollController: _numberController,
                          itemExtent: 40,
                          onSelectedItemChanged: _onDurationCountChanged,
                          children: List.generate(
                            _maxNumber - _minNumber + 1,
                            (index) => Center(
                              child: AppText.title(
                                '${index + _minNumber}',
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: CupertinoPicker(
                          scrollController: _periodTypeController,
                          itemExtent: 40,
                          onSelectedItemChanged: _onPeriodTypeChanged,
                          children: _periodTypeLabels
                              .map(
                                (label) => Center(
                                  child: AppText.title(label),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                )
                .animate()
                .fade(delay: 200.ms, duration: 400.ms)
                .scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                  delay: 200.ms,
                  duration: 400.ms,
                  curve: Curves.easeOut,
                ),

            const SizedBox(height: AppSpacing.lg),

            AppText.body('Starting from', boldText: true),
            const SizedBox(height: AppSpacing.sm),
            AppContainer(
              onTap: _pickStartDate,
              padding: const EdgeInsets.all(AppSpacing.smx),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_selectedPeriodType != TimePeriodType.week) ...[
                    AppText.body(_formatStartDate()),
                  ] else ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText.body(
                          'Week ${_startDate.getWeekNumber()} in ${_startDate.year}',
                        ),
                        AppText.medium(
                          _startDate.getReadableWeekRange(),
                          colorType: AppColorType.textLight,
                        ),
                      ],
                    ),
                  ],
                  const AppIcon(
                    color: AppColorType.textLight,
                    icon: Icons.calendar_today_rounded,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
