part of '../../typed_routes.dart';

// ----------- Menu Page -----------
class MenuRoute extends AuthRequiredRouteData with $MenuRoute {
  const MenuRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const MenuPage();
}

// ----------- All Journal Entries Page -----------
class AllJournalEntriesRoute extends AuthRequiredRouteData
    with $AllJournalEntriesRoute {
  const AllJournalEntriesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AllJournalEntriesPage();
}

// ----------- Achievement List Page -----------
class AchievementListRoute extends AuthRequiredRouteData
    with $AchievementListRoute {
  const AchievementListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AchievementListPage();
}

// ----------- Achievement Detail Page -----------
class AchievementDetailRoute extends AuthRequiredRouteData
    with $AchievementDetailRoute {
  const AchievementDetailRoute({required this.definitionId});

  final String definitionId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      AchievementDetailPage(definitionId: definitionId);
}

// ----------- Settings Page -----------
class SettingsRoute extends AuthRequiredRouteData with $SettingsRoute {
  const SettingsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsPage();
}

// ----------- Settings Appearance Page -----------
class SettingsAppearanceRoute extends AuthRequiredRouteData
    with $SettingsAppearanceRoute {
  const SettingsAppearanceRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsAppearancePage();
}

// ----------- Settings Notifications Page -----------
class SettingsNotificationsRoute extends AuthRequiredRouteData
    with $SettingsNotificationsRoute {
  const SettingsNotificationsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsNotificationsPage();
}

// ----------- Settings Security Page -----------
class SettingsSecurityRoute extends AuthRequiredRouteData
    with $SettingsSecurityRoute {
  const SettingsSecurityRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsSecurityPage();
}

// ----------- Settings Privacy Page -----------
class SettingsPrivacyRoute extends AuthRequiredRouteData
    with $SettingsPrivacyRoute {
  const SettingsPrivacyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsPrivacyPage();
}

// ----------- Settings Support Page -----------
class SettingsSupportRoute extends AuthRequiredRouteData
    with $SettingsSupportRoute {
  const SettingsSupportRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsSupportPage();
}

// ----------- Settings Account Page -----------
class SettingsAccountRoute extends AuthRequiredRouteData
    with $SettingsAccountRoute {
  const SettingsAccountRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsAccountPage();
}

// ----------- Settings Sync Page -----------
class SettingsSyncRoute extends AuthRequiredRouteData with $SettingsSyncRoute {
  const SettingsSyncRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsSyncPage();
}

// ----------- Settings Recovery Code Page -----------
// Shell-scoped recovery code route - keeps bottom nav visible. The global
// RecoveryCodeDisplayRoute is used for key recovery and onboarding.
class SettingsRecoveryCodeRoute extends AuthRequiredRouteData
    with $SettingsRecoveryCodeRoute {
  const SettingsRecoveryCodeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const RecoveryCodeDisplayPage();
}

// ----------- Change Password Page -----------
class ChangePasswordRoute extends AuthRequiredRouteData
    with $ChangePasswordRoute {
  const ChangePasswordRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ChangePasswordPage();
}

// ----------- Key Transfer QR Page -----------
class KeyTransferQrRoute extends AuthRequiredRouteData
    with $KeyTransferQrRoute {
  const KeyTransferQrRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const KeyTransferQrPage();
}

// ----------- Link Account Page -----------
class LinkAccountRoute extends AuthRequiredRouteData with $LinkAccountRoute {
  const LinkAccountRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const LinkAccountPage();
}

// ----------- Bug Report Page -----------
class BugReportRoute extends AuthRequiredRouteData with $BugReportRoute {
  const BugReportRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const BugReportPage();
}

// ----------- Adventure Board Page -----------
class AdventureBoardRoute extends AuthRequiredRouteData
    with $AdventureBoardRoute {
  const AdventureBoardRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AdventureBoardPage();
}

// ----------- Adventure Quest Detail Page -----------
class AdventureQuestDetailRoute extends AuthRequiredRouteData
    with $AdventureQuestDetailRoute {
  const AdventureQuestDetailRoute({
    required this.questId,
    required this.viewState,
  });

  final String questId;
  final QuestViewState viewState;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      AdventureQuestDetailPage(questId: questId, viewState: viewState);
}

// ----------- Shop Page -----------
class ShopRoute extends AuthRequiredRouteData with $ShopRoute {
  const ShopRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const ShopPage();
}

// ----------- Modify Wishlist Item Page -----------
class ModifyWishlistItemRoute extends AuthRequiredRouteData
    with $ModifyWishlistItemRoute {
  const ModifyWishlistItemRoute({this.existingItemId});

  final String? existingItemId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ModifyWishlistItemPage(existingItemId: existingItemId);
}

// ----------- Wishlist Item Detail Page -----------
class WishlistItemDetailRoute extends AuthRequiredRouteData
    with $WishlistItemDetailRoute {
  const WishlistItemDetailRoute({required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      WishlistItemDetailPage(itemId: itemId);
}

// ----------- Inventory Page -----------
class InventoryRoute extends AuthRequiredRouteData with $InventoryRoute {
  const InventoryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const InventoryPage();
}

// ----------- Equipment Page -----------
class EquipmentRoute extends AuthRequiredRouteData with $EquipmentRoute {
  const EquipmentRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ProfilePage();
}

// ----------- Arena Page -----------
class ArenaRoute extends AuthRequiredRouteData with $ArenaRoute {
  const ArenaRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const ArenaPage();
}

// ----------- Leaderboard Page -----------
class LeaderboardRoute extends AuthRequiredRouteData with $LeaderboardRoute {
  const LeaderboardRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const LeaderboardPage();
}

// ----------- User Equipment Page (read-only) -----------
class UserEquipmentRoute extends AuthRequiredRouteData
    with $UserEquipmentRoute {
  const UserEquipmentRoute({required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      UserEquipmentPage(userId: userId);
}

// ----------- What's New Page -----------
class WhatsNewRoute extends AuthRequiredRouteData with $WhatsNewRoute {
  const WhatsNewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const WhatsNewPage();
}
