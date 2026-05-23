import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/leaderboard/domain/models/leaderboard_entry.dart';
import 'package:scope/features/profile/presentation/widgets/app_circle_avatar.dart';
import 'package:scope/features/tasks/presentation/widgets/exp_amount.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_design/scope_design.dart';

class LeaderboardRow extends StatelessWidget {
  const LeaderboardRow({
    required this.entry,
    required this.isCurrentUser,
    super.key,
  });

  final LeaderboardEntry entry;
  final bool isCurrentUser;

  static const _classAssetBasePath = 'lib/app/assets/images/items';

  static const Map<AvatarClass, String> _classIcons = {
    AvatarClass.knight: 'lib/app/assets/images/decorations/shield.png',
    AvatarClass.wizard: '$_classAssetBasePath/wizard-wep-4.png',
    AvatarClass.archer: '$_classAssetBasePath/archer-wep-4.png',
    AvatarClass.rogue: '$_classAssetBasePath/rogue-wep-1.png',
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xxs,
      ),
      child: AppContainer(
        customRadius: 0,
        backgroundColor: isCurrentUser
            ? AppColorType.primaryTransparent
            : AppColorType.container,
        onTap: () {
          if (isCurrentUser) {
            const EquipmentRoute().push<void>(context);
          } else {
            UserEquipmentRoute(userId: entry.id).push<void>(context);
          }
        },
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Row(
          children: [
            _buildRankBadge(),
            const SizedBox(width: AppSpacing.sm),
            AppUserAvatar(
              user: _toAppUser(),
              avatarSize: 40,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: _buildInfo()),
            const SizedBox(width: AppSpacing.sm),
            _buildExpBadge(),
          ],
        ),
      ),
    );
  }

  Widget _buildRankBadge() {
    final isTopThree = entry.rank <= 3;
    final rankColor = switch (entry.rank) {
      1 => AppColorType.secondary,
      2 => AppColorType.ternary,
      3 => AppColorType.ternaryDeep,
      _ => AppColorType.textLight,
    };

    return SizedBox(
      width: 36,
      child: Center(
        child: AppText.medium(
          '#${entry.rank}',
          boldText: isTopThree,
          colorType: rankColor,
        ),
      ),
    );
  }

  Widget _buildInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Flexible(
              child: AppText.body(
                entry.userName,
                boldText: true,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (entry.avatarClass != null) ...[
              AppImage.asset(
                assetPath: _classIcons[entry.avatarClass]!,
                height: 25,
                fit: BoxFit.contain,
              ),
            ],
          ],
        ),
        Row(
          children: [
            AppText.small(
              entry.avatarClass != null
                  ? 'Level ${entry.level} ${entry.avatarClass!.name[0].toUpperCase()}${entry.avatarClass!.name.substring(1)}'
                  : 'Level ${entry.level}',
              colorType: AppColorType.textLight,
            ),

            if (DateTime.now().difference(entry.createdAt).inHours < 72) ...[
              AppText.small('  -  ', colorType: AppColorType.textLight),
              AppText.small(
                'New player',
                colorType: AppColorType.ternaryDeep,
                boldText: true,
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildExpBadge() {
    return ExpAmount(
      customLabel: AppText.small(
        '${entry.expAmount}',
        colorType: AppColorType.progressYellow,
        boldText: true,
      ),
    );
  }

  AppUser _toAppUser() {
    return AppUser(
      id: entry.id,
      userName: entry.userName,
      isAnonymous: false,
      email: '',
      isDeleted: false,
      goldAmount: 0,
      expAmount: entry.expAmount,
      avatarClass: entry.avatarClass,
      profilePictureFilename: entry.profilePictureFilename,
    );
  }
}
