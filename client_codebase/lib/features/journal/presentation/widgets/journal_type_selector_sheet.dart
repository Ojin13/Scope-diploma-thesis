import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/date_picker_service.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/journal/retrospection_category.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// caller must pass only global question sets, not goal linked ones
class JournalTypeSelectorSheet extends StatefulWidget {
  const JournalTypeSelectorSheet({
    required this.questionSets,
    this.lockedTimePeriod,
    this.purpose,
    super.key,
  });

  final List<GuidedJournalQuestionSet> questionSets;
  // when set the period selector is hidden
  final TimePeriod? lockedTimePeriod;
  // filters sets and is passed through to created entries
  final JournalEntryPurpose? purpose;

  @override
  State<JournalTypeSelectorSheet> createState() =>
      _JournalTypeSelectorSheetState();
}

class _JournalTypeSelectorSheetState extends State<JournalTypeSelectorSheet> {
  TimePeriodType _selectedPeriodType = TimePeriodType.day;
  DateTime _selectedDate = MockableDate.localNow();

  bool get _isLocked => widget.lockedTimePeriod != null;

  TimePeriod get _timePeriod =>
      widget.lockedTimePeriod ??
      TimePeriod.temporary(
        timePeriodType: _selectedPeriodType,
        timeValue: _selectedDate,
      );

  TimePeriodType get _effectivePeriodType =>
      widget.lockedTimePeriod?.timePeriodType ?? _selectedPeriodType;

  List<GuidedJournalQuestionSet> get _filteredQuestionSets {
    return widget.questionSets.where((questionSet) {
      if (questionSet.targetedTimePeriodTypes.isNotEmpty &&
          !questionSet.targetedTimePeriodTypes.contains(_effectivePeriodType)) {
        return false;
      }

      if (widget.purpose != null) {
        return switch (widget.purpose!) {
          JournalEntryPurpose.plan => questionSet.isForPlanning,
          JournalEntryPurpose.retrospection =>
            questionSet.isForReflection &&
                questionSet.retrospectionCategory !=
                    RetrospectionCategory.goalProgress,
          JournalEntryPurpose.normalWrite => true,
        };
      }

      // plan and reflection sets are reached through dedicated slots
      if (questionSet.isForPlanning || questionSet.isForReflection) {
        return false;
      }

      return true;
    }).toList();
  }

  String get _sheetTitle {
    if (widget.purpose == null) {
      return 'New Journal Entry';
    }
    return switch (widget.purpose!) {
      JournalEntryPurpose.plan => 'New Plan Entry',
      JournalEntryPurpose.retrospection => 'New Reflection',
      JournalEntryPurpose.normalWrite => 'New Journal Entry',
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AppText.title(_sheetTitle, boldText: true),

        if (!_isLocked) ...[
          const SizedBox(height: AppSpacing.xs),
          _buildTimePeriodTypeSelector(),
          const SizedBox(height: AppSpacing.smx),
          _buildTimePeriodPicker(context),
        ],

        const SizedBox(height: AppSpacing.sm),
        const Divider(
          thickness: 0,
        ),
        const SizedBox(height: AppSpacing.sm),

        _buildFreeWriteOption(context),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(child: Divider(color: Colors.grey.shade600)),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
              ),
              child: AppText.small(
                'or choose a guided path',
                colorType: AppColorType.textLight,
              ),
            ),
            Expanded(child: Divider(color: Colors.grey.shade600)),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        ..._filteredQuestionSets.map(
          (path) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _buildGuidedPathOption(context, path),
          ),
        ),
      ],
    );
  }

  Widget _buildTimePeriodTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          'Select time period for your journal entry',
          colorType: AppColorType.textLight,
        ),

        const SizedBox(height: AppSpacing.sm),

        Row(
          children: TimePeriodType.values.map((type) {
            final isSelected = _selectedPeriodType == type;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: type != TimePeriodType.year ? AppSpacing.xs : 0,
                ),
                child: AppContainer(
                  showBorder: isSelected,
                  borderColor: AppColorType.primary,
                  backgroundColor: isSelected
                      ? AppColorType.primaryTransparent
                      : AppColorType.container,
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  onTap: () {
                    setState(() {
                      _selectedPeriodType = type;
                      _selectedDate = MockableDate.localNow();
                    });
                  },
                  child: Center(
                    child: AppText.medium(
                      type.displayName,
                      boldText: isSelected,
                      colorType: isSelected
                          ? AppColorType.white
                          : AppColorType.textPrimary,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTimePeriodPicker(BuildContext context) {
    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.xs),
      child: AppContainer(
        backgroundColor: AppColorType.inputColor,
        padding: const EdgeInsets.all(AppSpacing.smx),
        onTap: () async {
          final date = await DatePickerService.selectDate(
            context,
            helpText: 'Select ${_selectedPeriodType.displayName.toLowerCase()}',
            periodType: _selectedPeriodType,
          );
          if (date != null) {
            setState(() {
              _selectedDate = date;
            });
          }
        },
        child: Row(
          children: [
            const AppIcon(
              icon: Icons.calendar_today_rounded,
              color: AppColorType.primary,
              size: 20,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AppText.medium(_formatSelectedDate()),
            ),
            const AppIcon(
              icon: Icons.chevron_right_rounded,
              color: AppColorType.textLight,
            ),
          ],
        ),
      ),
    );
  }

  String _formatSelectedDate() {
    switch (_selectedPeriodType) {
      case TimePeriodType.day:
        return 'Journal for ${_selectedDate.toReadableDate()}';
      case TimePeriodType.week:
        return 'Journal for Week ${_selectedDate.getWeekNumber()} of ${_selectedDate.year}';
      case TimePeriodType.month:
        return 'Journal for ${_selectedDate.getMonthName()} ${_selectedDate.year}';
      case TimePeriodType.year:
        return 'Journal for year ${_selectedDate.year}';
    }
  }

  Widget _buildFreeWriteOption(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.sm),
      onTap: () {
        context.pop();
        CreateJournalEntryRoute.fromTimePeriod(
          timePeriod: _timePeriod,
          purpose: widget.purpose,
        ).push<void>(context);
      },
      child: Row(
        children: [
          const AppContainer(
            width: 48,
            height: 48,
            backgroundColor: AppColorType.ternaryTransparent,
            child: Center(
              child: AppIcon(
                icon: Icons.edit_note_rounded,
                color: AppColorType.ternary,
                size: 28,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.medium('Free Write', boldText: true),
                const SizedBox(height: AppSpacing.xxs),
                AppText.small(
                  'Write freely without prompts',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const AppIcon(
            icon: Icons.chevron_right_rounded,
            color: AppColorType.textLight,
          ),
        ],
      ),
    );
  }

  Widget _buildGuidedPathOption(
    BuildContext context,
    GuidedJournalQuestionSet questionSet,
  ) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.sm),
      onTap: () {
        context.pop();
        GuidedJournalEntryRoute.fromTimePeriod(
          questionSetId: questionSet.id,
          timePeriod: _timePeriod,
          purpose: widget.purpose,
        ).push<void>(context);
      },
      child: Row(
        children: [
          const AppContainer(
            width: 48,
            height: 48,
            backgroundColor: AppColorType.secondaryTransparent,
            child: Center(
              child: AppIcon(
                icon: Icons.auto_awesome_rounded,
                color: AppColorType.secondary,
                size: 28,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.medium(questionSet.name, boldText: true),
                const SizedBox(height: AppSpacing.xxs),
                AppText.small(
                  '${questionSet.questionCount} guided prompts',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),

          const AppIcon(
            icon: Icons.chevron_right_rounded,
            color: AppColorType.textLight,
          ),
        ],
      ),
    );
  }
}
