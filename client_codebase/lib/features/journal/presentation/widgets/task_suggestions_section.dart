import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/journal/presentation/pages/create_journal_entry_page/bloc/create_journal_entry_bloc.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class TaskSuggestionsSection extends StatefulWidget {
  const TaskSuggestionsSection({super.key});

  @override
  State<TaskSuggestionsSection> createState() => _TaskSuggestionsSectionState();
}

class _TaskSuggestionsSectionState extends State<TaskSuggestionsSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateJournalEntryBloc, CreateJournalEntryBlocState>(
      buildWhen: (previous, current) =>
          previous.suggestedTasks != current.suggestedTasks,
      builder: (context, state) {
        return AppContainer(
          width: double.infinity,
          backgroundColor: AppColorType.container,
          padding: const EdgeInsets.all(AppSpacing.smx),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => setState(() => _isExpanded = !_isExpanded),
                behavior: HitTestBehavior.opaque,
                child: Row(
                  children: [
                    Expanded(
                      child: AppText.medium(
                        'Related Tasks',
                        boldText: true,
                      ),
                    ),
                    AppIcon(
                      icon: _isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: AppColorType.textLight,
                    ),
                  ],
                ),
              ),
              if (_isExpanded) ...[
                const SizedBox(height: AppSpacing.xs),
                AppText.medium(
                  'Tasks from the selected time period you could write about in your journal entry.',
                  colorType: AppColorType.textLight,
                ),
                const SizedBox(height: AppSpacing.sm),
                ...state.suggestedTasks.map(
                  (task) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: AppContainer(
                      padding: const EdgeInsets.all(AppSpacing.smx),
                      backgroundColor: AppColorType.inputColor,
                      child: Row(
                        children: [
                          AppIcon(
                            icon: task.isCompleted
                                ? Icons.check_circle
                                : Icons.radio_button_off_rounded,
                            color: AppColorType.primaryDeep,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: AppText.medium(
                              task.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
