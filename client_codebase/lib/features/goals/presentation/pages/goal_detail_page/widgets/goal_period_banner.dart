import 'package:flutter/material.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/text/app_font_family.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class GoalPeriodBanner extends StatelessWidget {
  const GoalPeriodBanner({
    required this.periodType,
    required this.periodStart,
    this.cloudy = false,
    this.subtitle,
    this.labelOverride,
    this.onTap,
    super.key,
  });

  final TimePeriodType periodType;
  final DateTime periodStart;
  final String? subtitle;
  final bool cloudy;

  // premade goals pass ordinals like Month 1 here
  final String? labelOverride;

  final VoidCallback? onTap;

  String get _label =>
      labelOverride ??
      switch (periodType) {
        TimePeriodType.year => '${periodStart.year}',
        TimePeriodType.month =>
          '${periodStart.getMonthName()} ${periodStart.year}',
        TimePeriodType.week =>
          'Week ${periodStart.getWeekNumber()} of ${periodStart.year}',
        TimePeriodType.day => periodStart.getDayName(),
      };

  @override
  Widget build(BuildContext context) {
    final banner = SizedBox(
      width: double.infinity,
      height: 80,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            cloudy
                ? 'lib/app/assets/images/cloudy_sky.png'
                : 'lib/app/assets/images/blue_sky.png',
            fit: BoxFit.cover,
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText.body(
                  _label,
                  bigBody: true,
                  boldText: true,
                  fontFamily: AppFontFamily.eightBitDragon,
                  outlineColor: AppColorType.black,
                ),

                if (subtitle != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppText.body(
                    subtitle,
                    boldText: true,
                    fontFamily: AppFontFamily.eightBitDragon,
                    colorType: AppColorType.secondary,
                    outlineColor: AppColorType.black,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.baseRadius),
      child: onTap != null
          ? GestureDetector(onTap: onTap, child: banner)
          : banner,
    );
  }
}
