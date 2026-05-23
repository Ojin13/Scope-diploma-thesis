import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/goals/domain/models/goal_period_filter.dart';
import 'package:scope/features/journal/domain/models/journal_period_entries.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope/features/tasks/presentation/pages/time_period_detail/time_period_detail_page.dart';
import 'package:scope/features/tasks/presentation/services/tasks_build_predicate.dart';
import 'package:scope/features/tasks/presentation/widgets/time_period_card.dart';
import 'package:scope/features/tasks/presentation/widgets/time_period_viewer/go_to_current_period_fab.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class TimePeriodViewer extends StatefulWidget {
  const TimePeriodViewer({required this.timePeriodType, super.key});
  final TimePeriodType timePeriodType;

  @override
  State<TimePeriodViewer> createState() => _TimePeriodViewerState();
}

class _TimePeriodViewerState extends State<TimePeriodViewer> {
  static const int _initialPageIndex = 10000;

  // farther jumps resolve via jumpToPage, otherwise the PageView would
  // scrub through thousands of pages just to animate to now
  static const int _goToNowAnimationRunway = 2;

  late PageController _verticalPageController;
  late final DateTime _baseDate;
  late DateTime _currentDate;

  // true while go-to-now drives the PageView. stops intermediate onPageChanged
  // side effects so dispatch and rebase fire only once at the end.
  bool _isAnimatingToCurrent = false;

  @override
  void initState() {
    super.initState();
    final seed = context
        .read<TasksBloc>()
        .state
        .selectedDate
        .getStartOfTimePeriod(widget.timePeriodType);
    _baseDate = seed;
    _currentDate = seed;
    _verticalPageController = PageController(
      initialPage: _initialPageIndex,
    );
  }

  @override
  void dispose() {
    _verticalPageController.dispose();
    super.dispose();
  }

  DateTime _dateForPageIndex(int index) {
    // baseDate is kept at period start, so the result is period aligned too
    return _baseDate.advanceByPeriods(
      widget.timePeriodType,
      index - _initialPageIndex,
    );
  }

  int _pageIndexForDate(DateTime date) {
    final normalizedDate = date.getStartOfTimePeriod(widget.timePeriodType);
    final offset = _baseDate.periodsBetween(
      normalizedDate,
      widget.timePeriodType,
    );
    return _initialPageIndex + offset;
  }

  Future<void> _goToCurrentPeriod() async {
    final now = MockableDate.localNow().getStartOfTimePeriod(
      widget.timePeriodType,
    );
    final targetIndex = _pageIndexForDate(now);
    final currentIndex =
        _verticalPageController.page?.round() ?? _initialPageIndex;
    if (targetIndex == currentIndex) return;

    // without this, intermediate onPageChanged dispatches abort the animation
    _isAnimatingToCurrent = true;
    try {
      // far targets jump most of the way instantly, then animate the
      // last few pages so the user still sees motion
      final delta = (targetIndex - currentIndex).abs();
      if (delta > _goToNowAnimationRunway) {
        final approachIndex = targetIndex > currentIndex
            ? targetIndex - _goToNowAnimationRunway
            : targetIndex + _goToNowAnimationRunway;
        _verticalPageController.jumpToPage(approachIndex);
      }
      await _verticalPageController.animateToPage(
        targetIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } finally {
      _isAnimatingToCurrent = false;
    }

    _currentDate = now;
    if (mounted) setState(() {});
    if (!mounted) return;
    context.read<TasksBloc>().add(TasksBlocEvent.selectDate(now));
  }

  void _onVerticalPageChanged(int index) {
    if (_isAnimatingToCurrent) return;
    final newDate = _dateForPageIndex(index);
    _currentDate = newDate;
    context.read<TasksBloc>().add(TasksBlocEvent.selectDate(newDate));
    // defer rebuild so FAB visibility tracks isCurrentPeriod
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  void _openDetail(DateTime date) {
    final timePeriod = TimePeriod.temporary(
      timePeriodType: widget.timePeriodType,
      timeValue: date,
    );
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) {
          return TimePeriodDetailPage(timePeriod: timePeriod);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView.builder(
          controller: _verticalPageController,
          scrollDirection: Axis.vertical,
          onPageChanged: _onVerticalPageChanged,
          itemBuilder: (context, index) {
            final date = _dateForPageIndex(index);
            return GestureDetector(
              onTap: () => _openDetail(date),
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: _PeriodCardPage(
                  date: date,
                  timePeriodType: widget.timePeriodType,
                ),
              ),
            );
          },
        ),

        Positioned(
          right: 0,
          bottom: AppSpacing.md,
          child: GoToCurrentPeriodFab(
            visible: !_currentDate.isInSamePeriodAs(
              MockableDate.localNow(),
              widget.timePeriodType,
            ),
            onPressed: _goToCurrentPeriod,
          ),
        ),
      ],
    );
  }
}

class _PeriodCardPage extends StatelessWidget {
  const _PeriodCardPage({
    required this.date,
    required this.timePeriodType,
  });

  final DateTime date;
  final TimePeriodType timePeriodType;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProjectBloc, ProjectBlocState>(
      buildWhen: (previous, current) => previous.selection != current.selection,
      builder: (context, projectState) {
        return BlocBuilder<TasksBloc, TasksBlocState>(
          buildWhen: (previous, current) => TasksBuildPredicate.shouldRebuild(
            timePeriodType: timePeriodType,
            previous: previous,
            current: current,
            date: date,
          ),
          builder: (context, state) {
            final allTasks =
                state.tasksForTimePeriod[timePeriodType]?[date
                    .toReadableDate()] ??
                <Task>[];

            final tasks = allTasks.filterByProjectSelection(
              projectState.selection,
            );

            final periodEntries = state.journalEntries.forPeriod(
              date,
              timePeriodType,
            );
            final connectedGoals = state.allGoals.forPeriod(
              date,
              timePeriodType,
            );

            final card = Hero(
              tag:
                  'period_card_${timePeriodType.name}_'
                  '${date.toReadableDate()}',
              child: Material(
                type: MaterialType.transparency,
                child: TaskPeriodCard(
                  date: date,
                  taskList: tasks,
                  isToday: date.isInSamePeriodAs(
                    MockableDate.localNow(),
                    timePeriodType,
                  ),
                  timePeriodType: timePeriodType,
                  timePeriodLabel: date.timePeriodTitle(timePeriodType),
                  timePeriodValueLabel: date.timePeriodSubtitle(timePeriodType),
                  planEntry: periodEntries.planEntry,
                  retrospectionEntry: periodEntries.retrospectionEntry,
                  connectedGoals: connectedGoals,
                ),
              ),
            );

            return _ClippedCardWithOverflowHint(
              card: card,
              timePeriodType: timePeriodType,
            );
          },
        );
      },
    );
  }
}

class _ClippedCardWithOverflowHint extends StatefulWidget {
  const _ClippedCardWithOverflowHint({
    required this.card,
    required this.timePeriodType,
  });
  final Widget card;
  final TimePeriodType timePeriodType;

  @override
  State<_ClippedCardWithOverflowHint> createState() =>
      _ClippedCardWithOverflowHintState();
}

class _ClippedCardWithOverflowHintState
    extends State<_ClippedCardWithOverflowHint> {
  final GlobalKey _cardKey = GlobalKey();
  bool _overflows = false;

  @override
  void initState() {
    super.initState();
    _scheduleOverflowCheck();
  }

  @override
  void didUpdateWidget(covariant _ClippedCardWithOverflowHint oldWidget) {
    super.didUpdateWidget(oldWidget);
    _scheduleOverflowCheck();
  }

  void _scheduleOverflowCheck() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cardBox = _cardKey.currentContext?.findRenderObject() as RenderBox?;
      final parentBox = context.findRenderObject() as RenderBox?;
      if (cardBox == null || parentBox == null) return;

      final overflows = cardBox.size.height > parentBox.size.height;
      if (overflows != _overflows) {
        setState(() => _overflows = overflows);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox.expand(
          child: ClipRect(
            child: OverflowBox(
              alignment: Alignment.topCenter,
              maxHeight: double.infinity,
              child: KeyedSubtree(
                key: _cardKey,
                child: widget.card,
              ),
            ),
          ),
        ),
        if (_overflows)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: AppSpacing.xl,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Theme.of(context)
                            .extension<AppColors>()!
                            .getColor(AppColorType.backgroundColor)
                            .withValues(alpha: 0),
                        Theme.of(context)
                            .extension<AppColors>()!
                            .getColor(
                              AppColorType.backgroundColor,
                            )
                            .withValues(alpha: 230),
                      ],
                    ),
                  ),
                ),
                ColoredBox(
                  color: Theme.of(context)
                      .extension<AppColors>()!
                      .getColor(
                        AppColorType.backgroundColor,
                      )
                      .withAlpha(230),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppSpacing.md,
                      top: AppSpacing.md,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppText.medium(
                            'Expand this ${getTimePeriodName(widget.timePeriodType)}',
                            colorType: AppColorType.textLight,
                            boldText: true,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          const AppIcon(
                            icon: CupertinoIcons.chevron_down,
                            size: 16,
                            color: AppColorType.textLight,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
