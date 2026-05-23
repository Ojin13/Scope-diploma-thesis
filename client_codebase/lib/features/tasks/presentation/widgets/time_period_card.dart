import 'package:flutter/material.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/widgets/connected_goals_section.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart';
import 'package:scope/features/journal/domain/services/retrospection_availability_service.dart';
import 'package:scope/features/journal/presentation/widgets/journal_type_selector_sheet.dart';
import 'package:scope/features/journal/presentation/widgets/purpose_slot_card.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/presentation/widgets/task_list_with_creator.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class TaskPeriodCard extends StatelessWidget {
  const TaskPeriodCard({
    required this.date,
    required this.taskList,
    required this.timePeriodType,
    required this.isToday,
    required this.timePeriodLabel,
    required this.timePeriodValueLabel,
    super.key,
    this.planEntry,
    this.retrospectionEntry,
    this.connectedGoals = const [],
  });
  final DateTime date;
  final List<Task> taskList;
  final String timePeriodLabel;
  final String timePeriodValueLabel;
  final TimePeriodType timePeriodType;
  final bool isToday;
  final JournalEntry? planEntry;
  final JournalEntry? retrospectionEntry;
  final List<Goal> connectedGoals;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.containerDark,
      margin: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const Divider(height: 0),
          const SizedBox(height: AppSpacing.sm),

          _buildJournalSlots(context),

          if (connectedGoals.isNotEmpty &&
              timePeriodType != TimePeriodType.day) ...[
            const SizedBox(height: AppSpacing.sm),
            const Divider(
              thickness: 0,
              indent: AppSpacing.sm,
              endIndent: AppSpacing.sm,
            ),
            ConnectedGoalsSection(
              goals: connectedGoals,
              timePeriodType: timePeriodType,
            ),
          ] else ...[
            const SizedBox(height: AppSpacing.sm),
          ],

          const Divider(
            thickness: 0,
            indent: AppSpacing.sm,
            endIndent: AppSpacing.sm,
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.xs,
              left: AppSpacing.sm,
              right: AppSpacing.sm,
              bottom: AppSpacing.xs,
            ),
            child: AppText.medium(
              'Tasks',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ),
          if (taskList.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.smx,
                right: AppSpacing.smx,
                bottom: AppSpacing.sm,
              ),
              child: AppText.medium(
                'No tasks for this ${getTimePeriodName(timePeriodType)}',
                colorType: AppColorType.textDark,
              ),
            ),
          ],
          TaskListWithCreator(
            timePeriodType: timePeriodType,
            date: date,
            tasks: taskList,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.secondaryTransparent,
      roundBR: false,
      roundBL: false,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.body(
                timePeriodLabel,
                boldText: true,
                bigBody: true,
              ),
              if (timePeriodValueLabel.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xxs),
                AppText.medium(
                  timePeriodValueLabel,
                  colorType: AppColorType.textLight,
                ),
              ],
            ],
          ),

          const Spacer(),
          Row(
            children: [
              if (taskList.isNotEmpty) ...[
                Row(
                  children: [
                    AppText.medium(
                      '${taskList.numberOfCompletedTasks} / ${taskList.length}',
                      colorType: date.isBeforeThisDay()
                          ? taskList.numberOfCompletedTasks < taskList.length
                                ? AppColorType.errorLight
                                : AppColorType.textDark
                          : AppColorType.textPrimary,
                      boldText:
                          date.isBeforeThisDay() &&
                          taskList.numberOfCompletedTasks < taskList.length,
                    ),
                    if (taskList.numberOfCompletedTasks == taskList.length) ...[
                      const SizedBox(width: AppSpacing.xs),
                      const AppIcon(
                        icon: Icons.check_rounded,
                        color: AppColorType.secondary,
                        size: AppSpacing.md,
                      ),
                    ],
                  ],
                ),
                const SizedBox(width: AppSpacing.md),
              ] else ...[
                AppText.medium(
                  'No tasks',
                  colorType: date.isBeforeThisDay()
                      ? taskList.numberOfCompletedTasks < taskList.length
                            ? AppColorType.error
                            : AppColorType.textLight
                      : AppColorType.textLight,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  void _showJournalTypeSelectorSheet({
    required TimePeriod timePeriod,
    required JournalEntryPurpose purpose,
  }) {
    final facade = getIt<JournalEntryFacade>();
    final result = facade.watchGlobalQuestionSetsUsecase();

    switch (result) {
      case Success(:final value):
        // grab the first emission so we see the current question sets
        value.first.then((questionSets) {
          BottomSheetService.showBottomSheet<void>(
            child: JournalTypeSelectorSheet(
              questionSets: questionSets,
              lockedTimePeriod: timePeriod,
              purpose: purpose,
            ),
            scrollableContent: true,
            sheetExtend: 0.55,
          );
        });
      case Failure():
        break;
    }
  }

  Widget _buildJournalSlots(BuildContext context) {
    final timePeriod = TimePeriod.temporary(
      timePeriodType: timePeriodType,
      timeValue: date,
    );

    final isRetrospectionAvailable =
        RetrospectionAvailabilityService.isAvailable(
          type: timePeriodType,
          periodStart: date,
        );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PurposeSlotCard(
            timePeriodType: timePeriodType,
            isPlan: true,
            entry: planEntry,
            onTapCreate: () {
              _showJournalTypeSelectorSheet(
                timePeriod: timePeriod,
                purpose: JournalEntryPurpose.plan,
              );
            },
            onTapView: planEntry != null
                ? () => JournalEntryDetailRoute(
                    entryId: planEntry!.id,
                  ).push<void>(context)
                : null,
          ),
          if (isRetrospectionAvailable || retrospectionEntry != null) ...[
            const SizedBox(height: AppSpacing.sm),
            PurposeSlotCard(
              timePeriodType: timePeriodType,
              isPlan: false,
              entry: retrospectionEntry,
              onTapCreate: () {
                _showJournalTypeSelectorSheet(
                  timePeriod: timePeriod,
                  purpose: JournalEntryPurpose.retrospection,
                );
              },
              onTapView: retrospectionEntry != null
                  ? () => JournalEntryDetailRoute(
                      entryId: retrospectionEntry!.id,
                    ).push<void>(context)
                  : null,
            ),
          ],
        ],
      ),
    );
  }
}
