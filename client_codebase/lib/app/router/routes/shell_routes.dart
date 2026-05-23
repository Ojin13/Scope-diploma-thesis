part of '../typed_routes.dart';

const String _habitListPath = '/habit-list';
const String _taskListPath = '/tasks';
const String _goalListPath = '/goal-list';
const String _menuPath = '/menu';

@TypedStatefulShellRoute<AppShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<HabitsBranchData>(
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<HabitListRoute>(
          path: _habitListPath,
          name: 'HabitListPage',
        ),
        TypedGoRoute<ModifyHabitRoute>(
          path: '/modify-habit',
          name: 'ModifyHabitPage',
        ),
        TypedGoRoute<SearchIconRoute>(
          path: '/search-icon',
          name: 'SearchIconPage',
        ),
        TypedGoRoute<CreateHabitUnitRoute>(
          path: '/create-habit-unit',
          name: 'CreateHabitUnitPage',
        ),
        TypedGoRoute<EditHabitUnitRoute>(
          path: '/edit-habit-unit/:unitId',
          name: 'EditHabitUnitPage',
        ),
        TypedGoRoute<HabitRepetitionSetupRoute>(
          path: '/habit-repetition-setup',
          name: 'HabitRepetitionSetupPage',
        ),
        TypedGoRoute<HabitDetailRoute>(
          path: '/habit-detail/:habitId',
          name: 'HabitDetailPage',
        ),
        TypedGoRoute<SoldierDetailRoute>(
          path: '/soldier-detail/:habitId',
          name: 'SoldierDetailPage',
        ),
        TypedGoRoute<HabitTimerRoute>(
          path: '/habit-timer/:habitId',
          name: 'HabitTimerPage',
        ),
        TypedGoRoute<HabitLogListRoute>(
          path: '/habit-log-list/:habitId',
          name: 'HabitLogListPage',
        ),
        TypedGoRoute<HabitIntervalListRoute>(
          path: '/habit-interval-list/:habitId',
          name: 'HabitIntervalListPage',
        ),
        TypedGoRoute<PremadeHabitListRoute>(
          path: '/premade-habit-list',
          name: 'PremadeHabitListPage',
        ),
        TypedGoRoute<CustomPremadeHabitListRoute>(
          path: '/custom-premade-habit-list',
          name: 'CustomPremadeHabitListPage',
        ),
        TypedGoRoute<PremadeHabitDetailRoute>(
          path: '/premade-habit-detail/:premadeHabitId',
          name: 'PremadeHabitDetailPage',
        ),
        TypedGoRoute<HabitPublishRoute>(
          path: '/habit-publish-page/:habitId',
          name: 'HabitPublishPage',
        ),
      ],
    ),
    TypedStatefulShellBranch<TasksBranchData>(
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<TaskListRoute>(path: _taskListPath, name: 'TaskListPage'),
        TypedGoRoute<TaskSearchRoute>(
          path: '/tasks-search',
          name: 'TaskSearchPage',
        ),
        TypedGoRoute<CreateJournalEntryRoute>(
          path: '/create-journal-entry',
          name: 'CreateJournalEntryPage',
        ),
        TypedGoRoute<JournalEntryDetailRoute>(
          path: '/journal-entry-detail/:entryId',
          name: 'JournalEntryDetailPage',
        ),
        TypedGoRoute<ProjectManagementRoute>(
          path: '/projects',
          name: 'ProjectManagementPage',
        ),
        TypedGoRoute<ModifyProjectRoute>(
          path: '/modify-project',
          name: 'ModifyProjectPage',
        ),
      ],
    ),
    TypedStatefulShellBranch<GoalsBranchData>(
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<GoalListRoute>(path: _goalListPath, name: 'GoalListPage'),
        TypedGoRoute<GoalDetailRoute>(
          path: '/goal-detail/:goalId',
          name: 'GoalDetailPage',
        ),
        TypedGoRoute<InfocardDetailRoute>(
          path: '/infocard-detail/:infocardId',
          name: 'InfocardDetailPage',
        ),
        TypedGoRoute<PremadeGoalListRoute>(
          path: '/premade-goal-list',
          name: 'PremadeGoalListPage',
        ),
        TypedGoRoute<DungeonDetailRoute>(
          path: '/dungeon-detail/:dungeonId/:goalId',
          name: 'DungeonDetailPage',
        ),
        TypedGoRoute<CustomGoalSettingsRoute>(
          path: '/custom-goal-settings/:goalId',
          name: 'CustomGoalSettingsPage',
        ),
        TypedGoRoute<PremadeGoalDetailRoute>(
          path: '/premade-goal-detail/:premadeGoalId',
          name: 'PremadeGoalDetailPage',
        ),
      ],
    ),
    TypedStatefulShellBranch<MenuBranchData>(
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<MenuRoute>(path: _menuPath, name: 'MenuPage'),
        TypedGoRoute<AllJournalEntriesRoute>(
          path: '/all-journal-entries',
          name: 'AllJournalEntriesPage',
        ),
        TypedGoRoute<AchievementListRoute>(
          path: '/achievements',
          name: 'AchievementListPage',
        ),
        TypedGoRoute<AchievementDetailRoute>(
          path: '/achievement-detail/:definitionId',
          name: 'AchievementDetailPage',
        ),
        TypedGoRoute<SettingsRoute>(path: '/settings', name: 'SettingsPage'),
        TypedGoRoute<SettingsAppearanceRoute>(
          path: '/settings-appearance',
          name: 'SettingsAppearancePage',
        ),
        TypedGoRoute<SettingsNotificationsRoute>(
          path: '/settings-notifications',
          name: 'SettingsNotificationsPage',
        ),
        TypedGoRoute<SettingsSecurityRoute>(
          path: '/settings-security',
          name: 'SettingsSecurityPage',
        ),
        TypedGoRoute<SettingsRecoveryCodeRoute>(
          path: '/settings-recovery-code',
          name: 'SettingsRecoveryCodePage',
        ),
        TypedGoRoute<ChangePasswordRoute>(
          path: '/change-password',
          name: 'ChangePasswordPage',
        ),
        TypedGoRoute<KeyTransferQrRoute>(
          path: '/key-transfer-qr',
          name: 'KeyTransferQrPage',
        ),
        TypedGoRoute<SettingsPrivacyRoute>(
          path: '/settings-privacy',
          name: 'SettingsPrivacyPage',
        ),
        TypedGoRoute<SettingsSupportRoute>(
          path: '/settings-support',
          name: 'SettingsSupportPage',
        ),
        TypedGoRoute<SettingsAccountRoute>(
          path: '/settings-account',
          name: 'SettingsAccountPage',
        ),
        TypedGoRoute<SettingsSyncRoute>(
          path: '/settings-sync',
          name: 'SettingsSyncPage',
        ),
        TypedGoRoute<BugReportRoute>(
          path: '/bug-report',
          name: 'BugReportPage',
        ),
        TypedGoRoute<AdventureBoardRoute>(
          path: '/adventure-board',
          name: 'AdventureBoardPage',
        ),
        TypedGoRoute<AdventureQuestDetailRoute>(
          path: '/adventure-quest-detail/:questId',
          name: 'AdventureQuestDetailPage',
        ),
        TypedGoRoute<ShopRoute>(
          path: '/shop',
          name: 'ShopPage',
        ),
        TypedGoRoute<ModifyWishlistItemRoute>(
          path: '/wishlist/modify',
          name: 'ModifyWishlistItemPage',
        ),
        TypedGoRoute<WishlistItemDetailRoute>(
          path: '/wishlist/detail/:itemId',
          name: 'WishlistItemDetailPage',
        ),
        TypedGoRoute<InventoryRoute>(
          path: '/inventory',
          name: 'InventoryPage',
        ),
        TypedGoRoute<EquipmentRoute>(
          path: '/equipment',
          name: 'EquipmentPage',
        ),
        TypedGoRoute<ArenaRoute>(
          path: '/arena',
          name: 'ArenaPage',
        ),
        TypedGoRoute<LeaderboardRoute>(
          path: '/leaderboard',
          name: 'LeaderboardPage',
        ),
        TypedGoRoute<UserEquipmentRoute>(
          path: '/user-equipment/:userId',
          name: 'UserEquipmentPage',
        ),
        TypedGoRoute<WhatsNewRoute>(
          path: '/whats-new',
          name: 'WhatsNewPage',
        ),
        TypedGoRoute<LinkAccountRoute>(
          path: '/link-account',
          name: 'LinkAccountPage',
        ),
      ],
    ),
  ],
)
class AppShellRoute extends StatefulShellRouteData {
  const AppShellRoute();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) {
    return TabbedScaffold(navigationShell: navigationShell);
  }
}

class HabitsBranchData extends StatefulShellBranchData {
  const HabitsBranchData();

  static GlobalKey<NavigatorState> get $navigatorKey =>
      AppRouter.habitsNavigatorKey;
  static List<NavigatorObserver> get $observers => AppRouter.createObservers();
  static String get $initialLocation => _habitListPath;
}

class TasksBranchData extends StatefulShellBranchData {
  const TasksBranchData();

  static GlobalKey<NavigatorState> get $navigatorKey =>
      AppRouter.tasksNavigatorKey;
  static List<NavigatorObserver> get $observers => AppRouter.createObservers();
  static String get $initialLocation => _taskListPath;
}

class GoalsBranchData extends StatefulShellBranchData {
  const GoalsBranchData();

  static GlobalKey<NavigatorState> get $navigatorKey =>
      AppRouter.goalNavigatorKey;
  static List<NavigatorObserver> get $observers => AppRouter.createObservers();
  static String get $initialLocation => _goalListPath;
}

class MenuBranchData extends StatefulShellBranchData {
  const MenuBranchData();

  static GlobalKey<NavigatorState> get $navigatorKey =>
      AppRouter.menuNavigatorKey;
  static List<NavigatorObserver> get $observers => AppRouter.createObservers();
  static String get $initialLocation => _menuPath;
}
