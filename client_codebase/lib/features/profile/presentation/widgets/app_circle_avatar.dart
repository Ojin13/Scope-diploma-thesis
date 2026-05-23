import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/profile/presentation/bloc/avatar/avatar_bloc.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_design/widgets/images/app_image.dart';

class AppUserAvatar extends StatelessWidget {
  const AppUserAvatar({
    super.key,
    this.user,
    this.avatarSize = 60.0,
    this.isCircular = true,
    this.customRadius,
  });

  final AppUser? user;
  final double avatarSize;
  final bool isCircular;
  final double? customRadius;

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return _buildPlaceholder();
    }

    final cacheManager = getIt<ImageCacheRepository>().cacheManager;

    return BlocProvider(
      create: (context) =>
          getIt<AvatarBloc>()
            ..add(AvatarBlocEvent.watchAvatar(userId: user!.id)),
      child: BlocBuilder<AvatarBloc, AvatarBlocState>(
        builder: (context, state) {
          if (state.status == AvatarStatus.loaded && state.data != null) {
            return AppImage.network(
              networkPath: state.data!.signedUrl ?? '',
              cacheKey: state.data!.cacheKey,
              cacheManager: cacheManager,
              width: avatarSize,
              height: avatarSize,
              fit: BoxFit.cover,
              isCircular: isCircular,
              customRadius: customRadius,
              placeholder: (_, _) => _buildPlaceholder(),
              errorWidget: (_, _, _) => _buildPlaceholder(),
            );
          }
          return _buildPlaceholder();
        },
      ),
    );
  }

  Widget _buildPlaceholder() {
    final avatarClass = user?.avatarClass;
    final assetPath =
        avatarClass?.defaultProfileAssetPath ??
        AvatarClass.knight.defaultProfileAssetPath;

    return AppImage.asset(
      assetPath: assetPath,
      width: avatarSize,
      height: avatarSize,
      fit: BoxFit.cover,
      isCircular: isCircular,
      customRadius: customRadius,
    );
  }
}
