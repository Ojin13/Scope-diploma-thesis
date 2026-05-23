import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/goals/domain/models/goal_period_filter.dart';
import 'package:scope/features/journal/domain/models/journal_period_entries.dart';
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart';
import 'package:scope/features/journal/presentation/widgets/journal_type_selector_sheet.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope/features/tasks/presentation/services/tasks_build_predicate.dart';
import 'package:scope/features/tasks/presentation/widgets/time_period_card.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';

class TimePeriodDetailPage extends StatelessWidget {
  const TimePeriodDetailPage({required this.timePeriod, super.key});
  final TimePeriod timePeriod;

  String _buildTitle() =>
      timePeriod.timeValue.timePeriodTitle(timePeriod.timePeriodType);

  String _buildSubtitle() =>
      timePeriod.timeValue.timePeriodSubtitle(timePeriod.timePeriodType);

  bool _isCurrentPeriod() => timePeriod.timeValue.isInSamePeriodAs(
    MockableDate.localNow(),
    timePeriod.timePeriodType,
  );

  void _openJournalCreation() {
    final facade = getIt<JournalEntryFacade>();
    final result = facade.watchGlobalQuestionSetsUsecase();

    switch (result) {
      case Success(:final value):
        value.first.then((questionSets) {
          BottomSheetService.showBottomSheet<void>(
            child: JournalTypeSelectorSheet(
              questionSets: questionSets,
              lockedTimePeriod: timePeriod,
            ),
            scrollableContent: true,
            sheetExtend: 0.55,
          );
        });
      case Failure():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: '',
      showCancelIcon: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: AppSpacing.sm),
          child: AppButton.text(
            onPressed: _openJournalCreation,
            text: 'Journal',
            icon: Icons.menu_book_rounded,
            smallText: true,
            boldText: true,
            iconOnRight: true,
            iconPadding: const EdgeInsets.only(left: AppSpacing.sm),
          ),
        ),
      ],
      body: BlocBuilder<ProjectBloc, ProjectBlocState>(
        buildWhen: (previous, current) =>
            previous.selection != current.selection,
        builder: (context, projectState) {
          return BlocBuilder<TasksBloc, TasksBlocState>(
            buildWhen: (previous, current) => TasksBuildPredicate.shouldRebuild(
              timePeriodType: timePeriod.timePeriodType,
              previous: previous,
              current: current,
              date: timePeriod.timeValue,
            ),
            builder: (context, state) {
              final allTasks =
                  state.tasksForTimePeriod[timePeriod
                      .timePeriodType]?[timePeriod.timeValue
                      .toReadableDate()] ??
                  <Task>[];

              final tasks = allTasks.filterByProjectSelection(
                projectState.selection,
              );

              final periodEntries = state.journalEntries.forPeriod(
                timePeriod.timeValue,
                timePeriod.timePeriodType,
              );
              final connectedGoals = state.allGoals.forPeriod(
                timePeriod.timeValue,
                timePeriod.timePeriodType,
              );

              return SingleChildScrollView(
                child: Hero(
                  tag:
                      'period_card_'
                      '${timePeriod.timePeriodType.name}_'
                      '${timePeriod.timeValue.toReadableDate()}',
                  child: Material(
                    type: MaterialType.transparency,
                    child: TaskPeriodCard(
                      date: timePeriod.timeValue,
                      taskList: tasks,
                      isToday: _isCurrentPeriod(),
                      timePeriodType: timePeriod.timePeriodType,
                      timePeriodLabel: _buildTitle(),
                      timePeriodValueLabel: _buildSubtitle(),
                      planEntry: periodEntries.planEntry,
                      retrospectionEntry: periodEntries.retrospectionEntry,
                      connectedGoals: connectedGoals,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
