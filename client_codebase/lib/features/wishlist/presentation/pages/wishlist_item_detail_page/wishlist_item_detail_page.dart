import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/presentation/pages/wishlist_item_detail_page/bloc/wishlist_item_detail_bloc.dart';
import 'package:scope/features/wishlist/presentation/widgets/silver_amount.dart';
import 'package:scope/features/wishlist/presentation/widgets/wishlist_item_image.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_design/scope_design.dart';

class WishlistItemDetailPage extends StatelessWidget {
  const WishlistItemDetailPage({required this.itemId, super.key});

  final String itemId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<WishlistItemDetailBloc>()
            ..add(WishlistItemDetailBlocEvent.watchItem(itemId)),
      child: BlocConsumer<WishlistItemDetailBloc, WishlistItemDetailBlocState>(
        listener: (context, state) {
          if (state.blocStatus == WishlistItemDetailBlocStatus.error) {
            context.pop();
          }
        },

        builder: (context, state) {
          final item = state.item;
          return PageRoot(
            title: 'Custom reward',
            smallAppBarSubTitle: 'Save up for a reward',
            smallAppBar: true,
            actions: item != null
                ? [
                    AppIconButton(
                      size: AppSpacing.lg,
                      iconColor: AppColorType.textPrimary,
                      icon: Icons.mode_edit_outline_rounded,
                      onPressed: () {
                        ModifyWishlistItemRoute(
                          existingItemId: item.id,
                        ).push<void>(context);
                      },
                    ),
                  ]
                : [],
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WishlistItemDetailBlocState state,
  ) {
    if (state.blocStatus == WishlistItemDetailBlocStatus.loading ||
        state.item == null) {
      return const Center(child: AppLoader(loadingMessage: 'Loading item'));
    }

    final item = state.item!;
    final isPurchased = item.status == WishlistItemStatus.purchased;
    final canAfford = state.currentSilver >= item.silverPrice;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.md),
          _buildHeader(item, isPurchased),
          const SizedBox(height: AppSpacing.lg),
          _buildOverviewCard(item, state, isPurchased, canAfford),
          const SizedBox(height: AppSpacing.mdx),
          if (isPurchased)
            _buildPurchasedSection()
          else
            _buildBuySection(context, item, state, canAfford),
        ],
      ),
    );
  }

  Widget _buildHeader(
    WishlistItem item,
    bool isPurchased,
  ) {
    return Center(
      child: Column(
        children: [
          AppContainer(
            width: 140,
            height: 140,
            showBorder: true,
            borderColor: isPurchased
                ? AppColorType.textLight
                : AppColorType.ternary,
            child: WishlistItemImage(
              itemId: item.id,
              imageFilename: item.imageFilename,
              size: 140,
              isPurchased: isPurchased,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          AppText.title(
            item.name,
            textAlign: TextAlign.center,
            boldText: true,
          ),

          if (item.description != null && item.description!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            AppText.body(
              item.description ?? '',
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOverviewCard(
    WishlistItem item,
    WishlistItemDetailBlocState state,
    bool isPurchased,
    bool canAfford,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          'Overview',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppContainerDivided(
          compact: true,
          items: [
            _buildInfoRow(
              'Price',
              SilverAmount(
                customLabel: AppText.body(
                  '${item.silverPrice}',
                ),
              ),
            ),
            _buildInfoRow(
              'Your silver',
              SilverAmount(
                customSilverAmount: state.currentSilver,
                staticLabel: true,
              ),
            ),
            _buildInfoRow(
              'Saving since',
              AppText.body(
                item.createdAt.toReadableDate(),
                colorType: AppColorType.textLight,
              ),
            ),
            if (isPurchased && item.purchasedAt != null)
              _buildInfoRow(
                'Purchased on',
                AppText.body(
                  item.purchasedAt!.toLocal().toReadableDate(),
                  colorType: AppColorType.textLight,
                ),
              ),
            _buildInfoRow(
              'Status',
              AppText.body(
                isPurchased ? 'Purchased' : (canAfford ? 'Ready' : 'Saving up'),
                boldText: true,
                colorType: isPurchased || canAfford
                    ? AppColorType.progressGreen
                    : AppColorType.ternaryDeep,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, Widget trailing) {
    return Container(
      constraints: const BoxConstraints(minHeight: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.xs),
              child: AppText.body(label),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: trailing,
          ),
        ],
      ),
    );
  }

  Widget _buildBuySection(
    BuildContext context,
    WishlistItem item,
    WishlistItemDetailBlocState state,
    bool canAfford,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          'Progress',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.smx),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppProgressBar(
                value: state.currentSilver.toDouble(),
                maxValue: item.silverPrice.toDouble(),
                height: AppSpacing.mdx,
                showProgressDividers: false,
                foregroundColor: canAfford
                    ? AppColorType.progressGreen
                    : AppColorType.ternary,
                trailingValue: true,
                trailingValueAsPercentage: true,
                labelAbove: true,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton.largePrimary(
                text: canAfford
                    ? 'Buy for ${item.silverPrice} silver'
                    : 'Not enough silver',
                icon: Icons.shopping_cart_rounded,
                fullWidth: true,
                disabled: !canAfford,
                isLoading: state.isBuying,
                onPressed: () {
                  context.read<WishlistItemDetailBloc>().add(
                    WishlistItemDetailBlocEvent.buyItem(item.id),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPurchasedSection() {
    return AppContainer(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          AppText.body(
            'Already purchased',
            colorType: AppColorType.ternary,
            fontFamily: AppFontFamily.eightBitDragon,
          ),
          const SizedBox(height: AppSpacing.xxs),
          AppText.small(
            'Enjoy your reward - you earned it.',
            colorType: AppColorType.textLight,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
