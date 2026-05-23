import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/app/ui/widgets/brand_logo.dart';
import 'package:scope/app/ui/widgets/contact_section.dart';
import 'package:scope/features/checklist/presentation/widgets/checklist_progress_banner.dart';
import 'package:scope/features/homepage/presentation/widgets/profile_card.dart';
import 'package:scope/features/whats_new/presentation/pages/whats_new_page/bloc/whats_new_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  PackageInfo? _packageInfo;

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() => _packageInfo = info);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      customAppBarTitle: Row(
        children: [
          const BrandLogo(width: 32, height: 32),
          const SizedBox(width: AppSpacing.sm),
          AppText.title('Homepage'),
        ],
      ),
      body: _buildBody(context),
      actions: [
        const _WhatsNewIconButton(),
        Padding(
          padding: const EdgeInsets.only(right: AppSpacing.smx),
          child: AppIconButton(
            iconColor: AppColorType.textPrimary,
            icon: CupertinoIcons.settings,
            size: AppSpacing.lg,
            onPressed: () {
              const SettingsRoute().push<void>(context);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const ChecklistProgressBanner(
            padding: EdgeInsets.only(bottom: AppSpacing.xs),
            allowGlow: false,
          ),

          _buildAlphaVersionBanner(),

          const SizedBox(height: AppSpacing.xs),

          const ProfileCard(),

          const SizedBox(height: AppSpacing.lg),
          _buildSectionTitle('Adventure time', Icons.cabin_outlined),

          const SizedBox(height: AppSpacing.sm),
          MenuItemCard(
            icon: Icons.menu_book_rounded,
            title: 'Personal Journal',
            onTap: () => const AllJournalEntriesRoute().push<void>(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          MenuItemCard(
            icon: CupertinoIcons.map,
            title: 'Adventure Quests',
            onTap: () => const AdventureBoardRoute().push<void>(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          MenuItemCard(
            icon: Icons.sports_kabaddi,
            title: 'Arena',
            onTap: () => const ArenaRoute().push<void>(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          MenuItemCard(
            icon: Icons.storefront_rounded,
            title: 'Shop',
            onTap: () => const ShopRoute().push<void>(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          MenuItemCard(
            icon: Icons.backpack_rounded,
            title: 'Inventory',
            onTap: () => const InventoryRoute().push<void>(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          MenuItemCard(
            icon: Icons.leaderboard,
            title: 'Leaderboard',
            onTap: () => const LeaderboardRoute().push<void>(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          MenuItemCard(
            icon: Icons.emoji_events,
            title: 'Achievements',
            onTap: () => const AchievementListRoute().push<void>(context),
          ),

          const SizedBox(height: AppSpacing.lg),
          const ContactSection(),
          if (_packageInfo != null) ...[
            const SizedBox(height: AppSpacing.xl),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: AppText.small(
                'v${_packageInfo!.version} (${_packageInfo!.buildNumber})',
                colorType: AppColorType.textLight,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAlphaVersionBanner() {
    return AppContainer(
      onTap: () => const BugReportRoute().push<void>(context),
      backgroundColor: AppColorType.secondaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.smx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.info_outline_rounded,
                color: AppColorType.secondary,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.medium(
                'This is an alpha version',
                boldText: true,
                colorType: AppColorType.secondary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.small(
            'Please remember that you are using an early development version of this app. There will be bugs. If you encounter any, please report it in the bug report or on the discord server and we will fix it asap. Thank you!',
            colorType: AppColorType.textPrimary,
          ),
          const SizedBox(height: AppSpacing.sm),

          Row(
            children: [
              AppText.small(
                'Create bug report',
                boldText: true,
              ),
              const SizedBox(
                width: AppSpacing.xxs,
              ),
              const AppIcon(
                icon: Icons.chevron_right_rounded,
                size: AppSpacing.md,
                color: AppColorType.secondary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          AppIcon(
            icon: icon,
            color: AppColorType.primary,
            size: AppSpacing.md,
          ),
          const SizedBox(width: AppSpacing.sm),

          AppText.body(
            title,
            boldText: true,
            colorType: AppColorType.textLight,
          ),
        ],
      ),
    );
  }
}

class _WhatsNewIconButton extends StatelessWidget {
  const _WhatsNewIconButton();

  static const double _dotSize = 8;

  @override
  Widget build(BuildContext context) {
    final hasUnseen = context.select<WhatsNewBloc, bool>(
      (bloc) => bloc.state.hasUnseenItems,
    );
    final dotColor = Theme.of(
      context,
    ).extension<AppColors>()!.getColor(AppColorType.primary);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        AppIconButton(
          iconColor: AppColorType.textPrimary,
          icon: Icons.campaign_outlined,
          size: AppSpacing.lg,
          onPressed: () {
            const WhatsNewRoute().push<void>(context);
          },
        ),
        if (hasUnseen)
          Positioned(
            top: AppSpacing.xs,
            right: AppSpacing.xs,
            child: Container(
              width: _dotSize,
              height: _dotSize,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}
