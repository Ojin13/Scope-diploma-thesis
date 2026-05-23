import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/profile/presentation/widgets/app_circle_avatar.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_design/scope_design.dart';

class AuthorAttribution extends StatelessWidget {
  const AuthorAttribution({
    required this.author,
    super.key,
    this.avatarSize = 30.0,
    this.prefix = 'Created by',
  });

  final AppUser author;
  final double avatarSize;
  final String prefix;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        UserEquipmentRoute(userId: author.id).push<void>(context);
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppUserAvatar(avatarSize: avatarSize, user: author),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: AppText.medium(
              author.userName.isNotEmpty
                  ? '$prefix ${author.userName}'
                  : '$prefix ...',
              colorType: AppColorType.textLight,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
