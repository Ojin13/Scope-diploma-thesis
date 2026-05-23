import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class EarlyUnlockModal extends StatelessWidget {
  const EarlyUnlockModal({
    required this.info,
    required this.premadeGoal,
    super.key,
  });

  final EarlyUnlockInfo info;
  final PremadeGoal premadeGoal;

  static Future<bool?> show(
    BuildContext context, {
    required EarlyUnlockInfo info,
    required PremadeGoal premadeGoal,
  }) {
    return showDialog<bool>(
      context: context,
      barrierColor: Colors.black87,
      builder: (_) => EarlyUnlockModal(
        info: info,
        premadeGoal: premadeGoal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = _formatPlannedDate(
      info.plannedStart,
      premadeGoal.timePeriodType,
    );

    final isFree = info.goldCost == 0;

    return BaseModal(
      showCloseButton: false,
      title: 'Unlock Early?',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText.body(
            'This phase is scheduled to unlock on $formattedDate.',
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.medium(
            'Building real habits takes time. Rushing through '
            "won't help you grow - but if you're ready, you can "
            'unlock it now.',
            colorType: AppColorType.textDark,
          ),
        ],
      ),
      actions: [
        AppButton.text(
          text: 'Wait',
          textColor: AppColorType.primary,
          onPressed: () => context.pop(false),
        ),
        AppButton.text(
          text: isFree ? 'Unlock now' : 'Unlock for ${info.goldCost}g',
          boldText: true,
          textColor: AppColorType.primary,
          onPressed: () => context.pop(true),
        ),
      ],
    );
  }

  String _formatPlannedDate(DateTime date, TimePeriodType periodType) {
    return switch (periodType) {
      TimePeriodType.year => '${date.year}',
      TimePeriodType.month => '${date.getMonthName()} ${date.year}',
      TimePeriodType.week =>
        'the week of ${date.getMonthName().substring(0, 3)} ${date.day}',
      TimePeriodType.day => date.toReadableDate(),
    };
  }
}
