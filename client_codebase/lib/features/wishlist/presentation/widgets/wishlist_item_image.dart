import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/wishlist/presentation/bloc/wishlist_image/wishlist_image_bloc.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class WishlistItemImage extends StatelessWidget {
  const WishlistItemImage({
    required this.itemId,
    required this.size,
    this.imageFilename,
    this.isPurchased = false,
    super.key,
  });

  final String itemId;
  final String? imageFilename;
  final double size;
  final bool isPurchased;

  @override
  Widget build(BuildContext context) {
    if (imageFilename == null) {
      return _buildPlaceholder();
    }

    final cacheManager = getIt<ImageCacheRepository>().cacheManager;

    return BlocProvider(
      create: (_) => getIt<WishlistImageBloc>()
        ..add(
          WishlistImageBlocEvent.loadImage(
            itemId: itemId,
            filename: imageFilename!,
          ),
        ),
      child: BlocBuilder<WishlistImageBloc, WishlistImageBlocState>(
        builder: (context, state) {
          if (state.status == WishlistImageStatus.loaded &&
              state.data != null) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.smallRadius),
              child: AppImage.network(
                networkPath: state.data!.signedUrl ?? '',
                cacheKey: state.data!.cacheKey,
                cacheManager: cacheManager,
                width: size,
                height: size,
                fit: BoxFit.cover,
                placeholder: (_, _) => _buildPlaceholder(),
                errorWidget: (_, _, _) => _buildPlaceholder(),
              ),
            );
          }
          return _buildPlaceholder();
        },
      ),
    );
  }

  Widget _buildPlaceholder() {
    return AppContainer(
      backgroundColor: AppColorType.container,
      width: size,
      height: size,
      child: Center(
        child: AppIcon(
          icon: CupertinoIcons.cube_box,
          size: size * 0.5,
          color: AppColorType.ternaryDeep,
        ),
      ),
    );
  }
}
