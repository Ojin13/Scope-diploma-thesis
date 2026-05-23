import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/journal/presentation/pages/create_journal_entry_page/bloc/create_journal_entry_bloc.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitStatisticsSection extends StatefulWidget {
  const HabitStatisticsSection({super.key});

  @override
  State<HabitStatisticsSection> createState() => _HabitStatisticsSectionState();
}

class _HabitStatisticsSectionState extends State<HabitStatisticsSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateJournalEntryBloc, CreateJournalEntryBlocState>(
      buildWhen: (previous, current) =>
          previous.habitStatistics != current.habitStatistics,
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
                        'Related Habit Completions',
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
                  'Habits completed during the selected time period that you could write about in your journal entry.',
                  colorType: AppColorType.textLight,
                ),
                const SizedBox(height: AppSpacing.sm),
                ...state.habitStatistics.map(
                  (statistic) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: AppContainer(
                      padding: const EdgeInsets.all(AppSpacing.smx),
                      backgroundColor: AppColorType.inputColor,
                      child: Row(
                        children: [
                          Expanded(
                            child: AppText.body(
                              statistic.habitName,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          AppText.medium(
                            statistic.totalValue.toDisplayStringWithUnit(
                              statistic.unit.name,
                              showUnit: true,
                              unitId: statistic.unit.id,
                            ),
                            colorType: AppColorType.primary,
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
