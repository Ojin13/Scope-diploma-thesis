import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/widgets/item_detail_sheet.dart';
import 'package:scope/features/inventory/presentation/widgets/item_list_card.dart';
import 'package:scope/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:scope/features/shop/domain/usecases/crud/reroll_shop_items_usecase.dart';
import 'package:scope/features/shop/presentation/models/shop_item_view_data.dart';
import 'package:scope/features/shop/presentation/pages/shop_page/bloc/shop_bloc.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope/features/wishlist/presentation/pages/wishlist_tab/bloc/wishlist_bloc.dart';
import 'package:scope/features/wishlist/presentation/widgets/silver_amount.dart';
import 'package:scope/features/wishlist/presentation/widgets/wishlist_item_card.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

const String _merchantImageAsset =
    'lib/app/assets/images/shop/gideon_mechant.png';

const double _heroImageHeight = 390;

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<ShopBloc>()..add(const ShopBlocEvent.watchShopItems()),
        ),
        BlocProvider(create: (_) => getIt<ProfileBloc>()),
        BlocProvider(
          create: (_) =>
              getIt<WishlistBloc>()..add(const WishlistBlocEvent.watchItems()),
        ),
      ],
      child: const _ShopPageContent(),
    );
  }
}

class _ShopPageContent extends StatefulWidget {
  const _ShopPageContent();

  @override
  State<_ShopPageContent> createState() => _ShopPageContentState();
}

class _ShopPageContentState extends State<_ShopPageContent> {
  int _currentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Time to gear-up',
      smallAppBar: true,
      includePadding: false,
      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: AppSpacing.md),
          child: _currentTabIndex == 0
              ? const GoldAmount()
              : const SilverAmount(),
        ),
      ],
      body: BlocBuilder<ShopBloc, ShopBlocState>(
        builder: (context, shopState) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadingEdge(
                  isVertical: true,
                  fadeStart: false,
                  fadeFraction: 0.5,
                  child: AppImage.asset(
                    assetPath: _merchantImageAsset,
                    width: MediaQuery.sizeOf(context).width,
                    height: _heroImageHeight,
                    fit: BoxFit.fitWidth,
                  ),
                ).animate().fadeIn(duration: 800.ms),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.title(
                        'Adventurer Shop',
                        colorType: AppColorType.textPrimary,
                        fontFamily: AppFontFamily.eightBitDragon,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppText.body(
                        "Browse today's selection of items. New stock arrives every day!",
                        colorType: AppColorType.textLight,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppTabBar(
                        hasContent: false,
                        currentIndex: _currentTabIndex,
                        onTabChanged: (index) {
                          setState(() {
                            _currentTabIndex = index;
                          });
                        },
                        tabs: [
                          AppTabBarData(title: 'Equipment'),
                          AppTabBarData(title: 'Wishlist'),
                        ],
                      ),
                      if (_currentTabIndex == 0) ...[
                        const SizedBox(height: AppSpacing.sm),
                        _buildRefreshRow(shopState),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),

                if (_currentTabIndex == 0)
                  ..._buildShopItems(context, shopState)
                else
                  ..._buildWishlistItems(context),

                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRefreshRow(ShopBlocState state) {
    return Builder(
      builder: (context) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (state.nextRefreshTime != null) ...[
              _ShopCountdownTimer(nextRefreshTime: state.nextRefreshTime!),
              const Spacer(),
            ] else
              const Spacer(),
            const SizedBox(width: AppSpacing.sm),
            _RerollButton(state: state),
          ],
        );
      },
    );
  }

  List<Widget> _buildShopItems(
    BuildContext context,
    ShopBlocState state,
  ) {
    if (state.blocStatus == ShopBlocStatus.loading) {
      return [
        const Padding(
          padding: EdgeInsets.only(top: AppSpacing.xxl),
          child: Center(
            child: AppLoader(loadingMessage: 'Loading shop...'),
          ),
        ),
      ];
    }

    if (state.blocStatus == ShopBlocStatus.error) {
      return [
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xxl),
          child: Center(
            child: TryAgainPlaceholder(
              message: 'Failed to load shop.',
              onTryAgain: () {
                context.read<ShopBloc>().add(
                  const ShopBlocEvent.retryWatch(),
                );
              },
            ),
          ),
        ),
      ];
    }

    if (state.items.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xxl),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIcon(
                  icon: Icons.storefront_outlined,
                  size: 64,
                  color: AppColorType.textLight,
                ),
                const SizedBox(height: AppSpacing.md),
                AppText.body(
                  'All items sold out!',
                  colorType: AppColorType.textLight,
                ),
                const SizedBox(height: AppSpacing.sm),
                AppText.small(
                  'New items arrive at 18:00.',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
        ),
      ];
    }

    return [
      for (int index = 0; index < state.items.length; index++)
        Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              child: ItemListCard(
                imageSize: 75,
                imagePath: state.items[index].item.imagePath,
                title: state.items[index].item.name,
                description: state.items[index].item.description
                    .toInventoryPreview(),
                itemTypeLabel: state.items[index].item.itemType.displayName,
                rarity: state.items[index].item.rarity,
                itemLevel: state.items[index].item.itemLevel,
                price: state.items[index].item.buyPrice,
                onTap: () async {
                  await _openItemDetails(context, state.items[index], state);
                },
              ),
            )
            .animate()
            .fadeIn(
              duration: 400.ms,
              delay: (50 * index).ms,
            )
            .slideY(
              begin: 0.1,
              end: 0,
              duration: 400.ms,
              delay: (50 * index).ms,
              curve: Curves.easeOut,
            ),
    ];
  }

  List<Widget> _buildWishlistItems(BuildContext context) {
    return [
      BlocBuilder<WishlistBloc, WishlistBlocState>(
        builder: (context, wishlistState) {
          if (wishlistState.blocStatus == WishlistBlocStatus.loading) {
            return const Padding(
              padding: EdgeInsets.only(top: AppSpacing.xxl),
              child: Center(
                child: AppLoader(loadingMessage: 'Loading wishlist...'),
              ),
            );
          }

          if (wishlistState.blocStatus == WishlistBlocStatus.error) {
            return Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xxl),
              child: Center(
                child: TryAgainPlaceholder(
                  message: 'Failed to load wishlist.',
                  onTryAgain: () {
                    context.read<WishlistBloc>().add(
                      const WishlistBlocEvent.watchItems(),
                    );
                  },
                ),
              ),
            );
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.medium(
                      'Save up for real-life rewards. Earn silver coins by completing tasks, logging habits, and writing journal entries to save-up for your reward.',
                      colorType: AppColorType.textLight,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    AppText.small(
                      'For example: Lets say you want to buy a new phone. Since its a big purchase, you set a price to 350 silver coins. Now you have a clear goal - every habit logged, task completed and journal written earns you one silver coin. Complete lets say 200 tasks and 150 habits and you can allow yourself to buy the phone as a reward for your consistency!',
                      colorType: AppColorType.textDark,
                    ),

                    const SizedBox(height: AppSpacing.md),

                    AppButton.largePrimary(
                      text: 'Add wishlist item',
                      icon: Icons.add_rounded,
                      fullWidth: true,
                      onPressed: () {
                        const ModifyWishlistItemRoute().push<void>(context);
                      },
                    ),
                    const SizedBox(height: AppSpacing.xs),
                  ],
                ),
              ),
              for (int index = 0; index < wishlistState.items.length; index++)
                Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.xs,
                      ),
                      child: WishlistItemCard(
                        item: wishlistState.items[index],
                        isPurchased:
                            wishlistState.items[index].status ==
                            WishlistItemStatus.purchased,
                        onTap: () {
                          WishlistItemDetailRoute(
                            itemId: wishlistState.items[index].id,
                          ).push<void>(context);
                        },
                        onBuy: () {
                          context.read<WishlistBloc>().add(
                            WishlistBlocEvent.buyItem(
                              wishlistState.items[index].id,
                            ),
                          );
                        },
                      ),
                    )
                    .animate()
                    .fadeIn(
                      duration: 400.ms,
                      delay: (50 * index).ms,
                    )
                    .slideY(
                      begin: 0.1,
                      end: 0,
                      duration: 400.ms,
                      delay: (50 * index).ms,
                      curve: Curves.easeOut,
                    ),
            ],
          );
        },
      ),
    ];
  }

  Future<void> _openItemDetails(
    BuildContext context,
    ShopItemViewData item,
    ShopBlocState state,
  ) async {
    await BottomSheetService.showBottomSheet<void>(
      scrollableContent: true,
      sheetExtend: 0.8,
      child: ItemDetailSheet(
        mode: ItemDetailSheetMode.shop,
        name: item.item.rarity.displayNameWithItem(item.item.name),
        description: item.item.description,
        imagePath: item.item.imagePath,
        itemTypeLabel: item.item.itemType.displayName,
        rarity: item.item.rarity,
        itemLevel: item.item.itemLevel,
        totalStats: item.item.totalStats,
        buyPrice: item.item.buyPrice,
        primaryActionLabel: 'Buy for ${item.item.buyPrice} gold',
        isPrimaryActionLoading: state.inFlightItemIds.contains(
          item.item.id,
        ),
        onPrimaryActionPressed: (sheetContext) async {
          sheetContext.pop();
          if (context.mounted) {
            context.read<ShopBloc>().add(
              ShopBlocEvent.buyItem(
                itemId: item.item.id,
                itemName: item.item.name,
                buyPrice: item.item.buyPrice,
              ),
            );
          }
        },
      ),
    );
  }
}

class _ShopCountdownTimer extends StatefulWidget {
  const _ShopCountdownTimer({required this.nextRefreshTime});

  final DateTime nextRefreshTime;

  @override
  State<_ShopCountdownTimer> createState() => _ShopCountdownTimerState();
}

class _ShopCountdownTimerState extends State<_ShopCountdownTimer> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.nextRefreshTime.difference(DateTime.now());

    if (remaining.isNegative) {
      return AppText.body(
        'Refreshing soon...',
        colorType: AppColorType.textLight,
      );
    }

    final hours = remaining.inHours;
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);

    final timeString =
        '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.small(
          'New items arrive in',
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.xxs),
        AppText.body(
          timeString,
          colorType: AppColorType.textPrimary,
          boldText: true,
        ),
      ],
    );
  }
}

class _RerollButton extends StatelessWidget {
  const _RerollButton({required this.state});

  final ShopBlocState state;

  @override
  Widget build(BuildContext context) {
    final avatarLevel =
        context.watch<ProfileBloc>().state.userLevel?.level ?? 1;
    final cost = calculateRerollCost(avatarLevel);

    return AppButton.text(
      text: 'New items ($cost gold)',
      icon: Icons.refresh_rounded,
      iconPadding: const EdgeInsets.only(right: AppSpacing.xs),
      isLoading: state.isRerolling,
      loadingText: 'Rerolling...',
      disabled: state.inFlightItemIds.isNotEmpty,
      showBorder: true,
      smallText: true,
      onPressed: () async {
        final confirmed = await ModalService.showModal<bool>(
          modal: BaseModal(
            showCloseButton: false,
            title: 'Reroll shop?',
            content: AppText.body(
              'This will replace all current items with new ones for $cost gold.',
              colorType: AppColorType.textDark,
            ),
            actions: [
              AppButton.text(
                text: 'Cancel',
                onPressed: () => context.pop(false),
              ),
              AppButton.text(
                text: 'Reroll',
                boldText: true,
                onPressed: () => context.pop(true),
              ),
            ],
          ),
        );
        if ((confirmed ?? false) && context.mounted) {
          context.read<ShopBloc>().add(const ShopBlocEvent.rerollShop());
        }
      },
    );
  }
}
