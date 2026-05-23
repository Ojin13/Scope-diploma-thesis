import 'package:flutter/material.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/bloc/dungeon_detail_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class DungeonInfoSection extends StatelessWidget {
  const DungeonInfoSection({required this.state, super.key});

  final DungeonDetailState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppContainerDivided(
          items: [
            _buildDetailRow(
              icon: Icons.trending_up_rounded,
              label: 'Recommended Level',
              subLabel: 'Habit companions level',
              trailing: AppText.body(
                state.recommendedLevel != null
                    ? 'Level ${state.recommendedLevel}'
                    : 'Unknown',
                colorType: AppColorType.textLight,
              ),
            ),
            _buildDetailRow(
              icon: Icons.history_rounded,
              label: 'Raid Attempts',
              subLabel: 'How many times you entered',
              trailing: AppText.body(
                '${state.numberOfAttempts}',
                colorType: AppColorType.textLight,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String subLabel,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(icon: icon, size: 18, color: AppColorType.primary),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(label, boldText: true),
                  AppText.medium(
                    subLabel,
                    colorType: AppColorType.textLight,
                  ),
                ],
              ),
            ],
          ),
          trailing,
        ],
      ),
    );
  }
}
