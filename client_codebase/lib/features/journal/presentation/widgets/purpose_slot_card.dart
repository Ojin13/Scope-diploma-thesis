import 'package:flutter/material.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/services/retrospection_availability_service.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class PurposeSlotCard extends StatelessWidget {
  const PurposeSlotCard({
    required this.timePeriodType,
    required this.isPlan,
    required this.onTapCreate,
    this.entry,
    this.onTapView,
    super.key,
  });

  final TimePeriodType timePeriodType;
  // true for plan, false for retrospection
  final bool isPlan;
  final JournalEntry? entry;
  final VoidCallback onTapCreate;
  final VoidCallback? onTapView;

  String get _title {
    if (isPlan) {
      return 'Your plan for the ${timePeriodType.name}:';
    }
    final name = RetrospectionAvailabilityService.getRetrospectionDisplayName(
      timePeriodType,
    );
    return '$name:';
  }

  String get _emptyActionText {
    if (isPlan) {
      return 'Add ${timePeriodType.name} plan';
    }
    return 'Add ${RetrospectionAvailabilityService.getRetrospectionDisplayName(timePeriodType).toLowerCase()}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.small(
          _title,
          colorType: AppColorType.textDark,
          boldText: true,
        ),
        const SizedBox(height: AppSpacing.xs),
        if (entry != null) _buildFilledSlot() else _buildEmptySlot(),
      ],
    );
  }

  Widget _buildFilledSlot() {
    return AppContainer(
      onTap: onTapView,
      backgroundColor: AppColorType.backgroundColor,

      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Row(
              children: [
                const AppIcon(
                  icon: Icons.checklist_rounded,
                  size: AppSpacing.md,
                  color: AppColorType.secondary,
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: AppText.medium(
                    entry!.headline,
                    colorType: AppColorType.textLight,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          const AppIcon(
            icon: Icons.chevron_right_rounded,
            size: AppSpacing.mdx,
            color: AppColorType.textDark,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptySlot() {
    return AppContainer(
      onTap: onTapCreate,
      backgroundColor: AppColorType.containerHeader,
      width: double.infinity,
      showBorder: true,
      useDashedBorder: true,
      borderColor: AppColorType.containerDecoration,
      borderWidth: 1,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.edit_note_rounded,
                size: AppSpacing.mdx,
                color: AppColorType.textLight,
              ),
              const SizedBox(width: AppSpacing.xs),
              AppText.medium(
                _emptyActionText,
                colorType: AppColorType.textLight,
              ),
            ],
          ),
          const SizedBox(width: AppSpacing.xs),
          const AppIcon(
            icon: Icons.add_rounded,
            size: AppSpacing.md,
            color: AppColorType.textDark,
          ),
        ],
      ),
    );
  }
}
