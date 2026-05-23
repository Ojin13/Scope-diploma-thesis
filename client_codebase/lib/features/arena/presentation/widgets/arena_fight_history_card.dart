import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/arena/domain/models/arena_fight_history_entry.dart';
import 'package:scope/features/profile/presentation/widgets/app_circle_avatar.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_design/scope_design.dart';

class ArenaFightHistoryCard extends StatelessWidget {
  const ArenaFightHistoryCard({required this.entry, super.key});

  final ArenaFightHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      onTap: () {
        UserEquipmentRoute(userId: entry.opponentId).push<void>(context);
      },
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          AppUserAvatar(
            user: _toAppUser(),
            avatarSize: 40,
          ),
          const SizedBox(width: AppSpacing.smx),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText.body(
                  entry.opponentName,
                  boldText: true,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppText.small(
                  '${DateFormat('MMM d, yyyy').format(entry.fightDate)} · ${entry.numberOfTurns} turns',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          _buildOutcomeBadge(),
        ],
      ),
    );
  }

  Widget _buildOutcomeBadge() {
    return AppContainer(
      backgroundColor: entry.isVictory
          ? AppColorType.primaryTransparent
          : AppColorType.errorTransparent,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.smx,
        vertical: AppSpacing.sm,
      ),
      child: AppText.small(
        entry.isVictory ? 'Won' : 'Lost',
        boldText: true,
        colorType: entry.isVictory
            ? AppColorType.progressGreen
            : AppColorType.errorLight,
      ),
    );
  }

  AppUser _toAppUser() {
    return AppUser(
      id: entry.opponentId,
      userName: entry.opponentName,
      isAnonymous: false,
      email: '',
      isDeleted: false,
      goldAmount: 0,
      expAmount: entry.opponentExpAmount,
      avatarClass: entry.opponentAvatarClass,
      profilePictureFilename: entry.opponentProfilePictureFilename,
    );
  }
}
