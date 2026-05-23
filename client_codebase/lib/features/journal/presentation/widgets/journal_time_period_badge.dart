import 'package:flutter/material.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class JournalTimePeriodBadge extends StatelessWidget {
  const JournalTimePeriodBadge({
    required this.timePeriod,
    this.showIcon = false,
    super.key,
  });

  final TimePeriod timePeriod;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final label = switch (timePeriod.timePeriodType) {
      TimePeriodType.day => 'Daily Journal',
      TimePeriodType.week => 'Weekly Journal',
      TimePeriodType.month => 'Monthly Journal',
      TimePeriodType.year => 'Yearly Journal',
    };

    final dateText = timePeriod.timeValue.toReadableDateByTimePeriodType(
      timePeriod.timePeriodType,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showIcon) ...[
          const AppIcon(
            icon: Icons.calendar_today,
            size: AppSpacing.smx,
            color: AppColorType.primary,
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
        AppText.small(
          label,
          colorType: AppColorType.primary,
          boldText: true,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        AppText.medium(
          ' - ',
          colorType: AppColorType.textDark,
        ),
        Flexible(
          child: AppText.small(
            dateText,
            colorType: AppColorType.textLight,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
