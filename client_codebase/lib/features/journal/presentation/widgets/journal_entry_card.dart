import 'package:flutter/material.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/services/retrospection_availability_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class JournalEntryCard extends StatelessWidget {
  const JournalEntryCard({
    required this.entry,
    required this.onTap,
    super.key,
  });

  final JournalEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = switch (entry.timePeriod.timePeriodType) {
      TimePeriodType.day => 'Daily Journal',
      TimePeriodType.week => 'Weekly Journal',
      TimePeriodType.month => 'Monthly Journal',
      TimePeriodType.year => 'Yearly Journal',
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: AppContainer(
        onTap: onTap,
        backgroundColor: AppColorType.container,
        padding: const EdgeInsets.all(AppSpacing.smx),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.small(
                    entry.timePeriod.timeValue.toReadableDateByTimePeriodType(
                      entry.timePeriod.timePeriodType,
                    ),
                    colorType: AppColorType.textLight,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  AppText.body(
                    entry.headline,
                    boldText: true,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),

                  Row(
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const AppIcon(
                            icon: Icons.calendar_today,
                            size: AppSpacing.smx,
                            color: AppColorType.primary,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          AppText.small(
                            label,
                            boldText: true,
                            colorType: AppColorType.textLight,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      if (entry.purpose != JournalEntryPurpose.normalWrite) ...[
                        const SizedBox(width: AppSpacing.sm),
                        AppContainer(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xxs,
                          ),
                          backgroundColor: AppColorType.primaryTransparent,
                          child: AppText.mini(
                            _getPurposeBadgeLabel(),
                            boldText: true,
                            colorType: AppColorType.textPrimary,
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: AppSpacing.xs),

                  AppText.small(
                    'Created at ${entry.createdAt.toReadableDateWithSeconds()}',
                    colorType: AppColorType.textDark,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            const AppIcon(
              icon: Icons.chevron_right,
              color: AppColorType.textLight,
            ),
          ],
        ),
      ),
    );
  }

  String _getPurposeBadgeLabel() {
    if (entry.purpose == JournalEntryPurpose.plan) {
      return 'Plan';
    }
    return RetrospectionAvailabilityService.getRetrospectionDisplayName(
      entry.timePeriod.timePeriodType,
    );
  }
}
