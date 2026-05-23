// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'typed_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $forceUpdateRoute,
  $loadingRoute,
  $checklistRoute,
  $checklistItemDetailRoute,
  $onboardingRoute,
  $authRoute,
  $forgotPasswordRoute,
  $keyRecoveryRoute,
  $qrScannerRoute,
  $encryptionKeyPinEntryRoute,
  $recoveryCodeEntryRoute,
  $postRecoverySyncRoute,
  $avatarClassSelectionRoute,
  $notificationPermissionRoute,
  $goalCreationWizardRoute,
  $guidedJournalEntryRoute,
  $battleRoute,
  $habitTimerBattleRoute,
  $pvpBattleRoute,
  $accountRecoveryRoute,
  $recoveryCodeDisplayRoute,
  $appShellRoute,
];

RouteBase get $forceUpdateRoute => GoRouteData.$route(
  path: '/force-update',
  name: 'force-update',
  factory: $ForceUpdateRoute._fromState,
);

mixin $ForceUpdateRoute on GoRouteData {
  static ForceUpdateRoute _fromState(GoRouterState state) =>
      const ForceUpdateRoute();

  @override
  String get location => GoRouteData.$location('/force-update');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loadingRoute => GoRouteData.$route(
  path: '/loading',
  name: 'LoadingPage',
  factory: $LoadingRoute._fromState,
);

mixin $LoadingRoute on GoRouteData {
  static LoadingRoute _fromState(GoRouterState state) => const LoadingRoute();

  @override
  String get location => GoRouteData.$location('/loading');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $checklistRoute => GoRouteData.$route(
  path: '/checklist',
  name: 'ChecklistPage',
  factory: $ChecklistRoute._fromState,
);

mixin $ChecklistRoute on GoRouteData {
  static ChecklistRoute _fromState(GoRouterState state) =>
      const ChecklistRoute();

  @override
  String get location => GoRouteData.$location('/checklist');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $checklistItemDetailRoute => GoRouteData.$route(
  path: '/checklist-item-detail/:itemType',
  name: 'ChecklistItemDetailPage',
  factory: $ChecklistItemDetailRoute._fromState,
);

mixin $ChecklistItemDetailRoute on GoRouteData {
  static ChecklistItemDetailRoute _fromState(GoRouterState state) =>
      ChecklistItemDetailRoute(itemType: state.pathParameters['itemType']!);

  ChecklistItemDetailRoute get _self => this as ChecklistItemDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/checklist-item-detail/${Uri.encodeComponent(_self.itemType)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboardingRoute => GoRouteData.$route(
  path: '/onboarding',
  name: 'OnboardingPage',
  factory: $OnboardingRoute._fromState,
);

mixin $OnboardingRoute on GoRouteData {
  static OnboardingRoute _fromState(GoRouterState state) =>
      const OnboardingRoute();

  @override
  String get location => GoRouteData.$location('/onboarding');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $authRoute => GoRouteData.$route(
  path: '/auth',
  name: 'AuthPage',
  factory: $AuthRoute._fromState,
);

mixin $AuthRoute on GoRouteData {
  static AuthRoute _fromState(GoRouterState state) => AuthRoute(
    mode:
        _$convertMapValue(
          'mode',
          state.uri.queryParameters,
          _$AuthFormModeEnumMap._$fromName,
        ) ??
        AuthFormMode.login,
  );

  AuthRoute get _self => this as AuthRoute;

  @override
  String get location => GoRouteData.$location(
    '/auth',
    queryParams: {
      if (_self.mode != AuthFormMode.login)
        'mode': _$AuthFormModeEnumMap[_self.mode],
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$AuthFormModeEnumMap = {
  AuthFormMode.register: 'register',
  AuthFormMode.login: 'login',
};

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}

RouteBase get $forgotPasswordRoute => GoRouteData.$route(
  path: '/forgot-password',
  name: 'ForgotPasswordPage',
  factory: $ForgotPasswordRoute._fromState,
);

mixin $ForgotPasswordRoute on GoRouteData {
  static ForgotPasswordRoute _fromState(GoRouterState state) =>
      const ForgotPasswordRoute();

  @override
  String get location => GoRouteData.$location('/forgot-password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $keyRecoveryRoute => GoRouteData.$route(
  path: '/key-recovery',
  name: 'KeyRecoveryPage',
  factory: $KeyRecoveryRoute._fromState,
);

mixin $KeyRecoveryRoute on GoRouteData {
  static KeyRecoveryRoute _fromState(GoRouterState state) =>
      const KeyRecoveryRoute();

  @override
  String get location => GoRouteData.$location('/key-recovery');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $qrScannerRoute => GoRouteData.$route(
  path: '/qr-scanner',
  name: 'QrScannerPage',
  factory: $QrScannerRoute._fromState,
);

mixin $QrScannerRoute on GoRouteData {
  static QrScannerRoute _fromState(GoRouterState state) =>
      const QrScannerRoute();

  @override
  String get location => GoRouteData.$location('/qr-scanner');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $encryptionKeyPinEntryRoute => GoRouteData.$route(
  path: '/encryption-key-pin-entry',
  name: 'EncryptionKeyPinEntryPage',
  factory: $EncryptionKeyPinEntryRoute._fromState,
);

mixin $EncryptionKeyPinEntryRoute on GoRouteData {
  static EncryptionKeyPinEntryRoute _fromState(GoRouterState state) =>
      const EncryptionKeyPinEntryRoute();

  @override
  String get location => GoRouteData.$location('/encryption-key-pin-entry');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $recoveryCodeEntryRoute => GoRouteData.$route(
  path: '/recovery-code-entry',
  name: 'RecoveryCodeEntryPage',
  factory: $RecoveryCodeEntryRoute._fromState,
);

mixin $RecoveryCodeEntryRoute on GoRouteData {
  static RecoveryCodeEntryRoute _fromState(GoRouterState state) =>
      const RecoveryCodeEntryRoute();

  @override
  String get location => GoRouteData.$location('/recovery-code-entry');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $postRecoverySyncRoute => GoRouteData.$route(
  path: '/post-recovery-sync',
  name: 'PostRecoverySyncPage',
  factory: $PostRecoverySyncRoute._fromState,
);

mixin $PostRecoverySyncRoute on GoRouteData {
  static PostRecoverySyncRoute _fromState(GoRouterState state) =>
      PostRecoverySyncRoute(
        isRecovery:
            _$convertMapValue(
              'is-recovery',
              state.uri.queryParameters,
              _$boolConverter,
            ) ??
            false,
      );

  PostRecoverySyncRoute get _self => this as PostRecoverySyncRoute;

  @override
  String get location => GoRouteData.$location(
    '/post-recovery-sync',
    queryParams: {
      if (_self.isRecovery != false) 'is-recovery': _self.isRecovery.toString(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}

RouteBase get $avatarClassSelectionRoute => GoRouteData.$route(
  path: '/avatar-class-selection',
  name: 'AvatarClassSelectionPage',
  factory: $AvatarClassSelectionRoute._fromState,
);

mixin $AvatarClassSelectionRoute on GoRouteData {
  static AvatarClassSelectionRoute _fromState(GoRouterState state) =>
      const AvatarClassSelectionRoute();

  @override
  String get location => GoRouteData.$location('/avatar-class-selection');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $notificationPermissionRoute => GoRouteData.$route(
  path: '/notification-permission',
  name: 'NotificationPermissionPage',
  factory: $NotificationPermissionRoute._fromState,
);

mixin $NotificationPermissionRoute on GoRouteData {
  static NotificationPermissionRoute _fromState(GoRouterState state) =>
      const NotificationPermissionRoute();

  @override
  String get location => GoRouteData.$location('/notification-permission');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $goalCreationWizardRoute => GoRouteData.$route(
  path: '/goals/create-wizard',
  name: 'GoalCreationWizard',
  factory: $GoalCreationWizardRoute._fromState,
);

mixin $GoalCreationWizardRoute on GoRouteData {
  static GoalCreationWizardRoute _fromState(GoRouterState state) =>
      const GoalCreationWizardRoute();

  @override
  String get location => GoRouteData.$location('/goals/create-wizard');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $guidedJournalEntryRoute => GoRouteData.$route(
  path: '/guided-journal-entry/:questionSetId/:periodType/:periodStart',
  name: 'GuidedJournalEntryPage',
  factory: $GuidedJournalEntryRoute._fromState,
);

mixin $GuidedJournalEntryRoute on GoRouteData {
  static GuidedJournalEntryRoute _fromState(GoRouterState state) =>
      GuidedJournalEntryRoute(
        questionSetId: state.pathParameters['questionSetId']!,
        periodType: state.pathParameters['periodType']!,
        periodStart: state.pathParameters['periodStart']!,
        goalId: state.uri.queryParameters['goal-id'],
        entryId: state.uri.queryParameters['entry-id'],
        purpose: state.uri.queryParameters['purpose'],
      );

  GuidedJournalEntryRoute get _self => this as GuidedJournalEntryRoute;

  @override
  String get location => GoRouteData.$location(
    '/guided-journal-entry/${Uri.encodeComponent(_self.questionSetId)}/${Uri.encodeComponent(_self.periodType)}/${Uri.encodeComponent(_self.periodStart)}',
    queryParams: {
      if (_self.goalId != null) 'goal-id': _self.goalId,
      if (_self.entryId != null) 'entry-id': _self.entryId,
      if (_self.purpose != null) 'purpose': _self.purpose,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $battleRoute => GoRouteData.$route(
  path: '/battle',
  name: 'BattlePage',
  factory: $BattleRoute._fromState,
);

mixin $BattleRoute on GoRouteData {
  static BattleRoute _fromState(GoRouterState state) => BattleRoute(
    questId: state.uri.queryParameters['quest-id'],
    dungeonId: state.uri.queryParameters['dungeon-id'],
    squadIndex: _$convertMapValue(
      'squad-index',
      state.uri.queryParameters,
      int.tryParse,
    ),
    soldierIds:
        state.uri.queryParametersAll['soldier-ids']?.map((e) => e).toList() ??
        const [],
  );

  BattleRoute get _self => this as BattleRoute;

  @override
  String get location => GoRouteData.$location(
    '/battle',
    queryParams: {
      if (_self.questId != null) 'quest-id': _self.questId,
      if (_self.dungeonId != null) 'dungeon-id': _self.dungeonId,
      if (_self.squadIndex != null) 'squad-index': _self.squadIndex!.toString(),
      if (!_$iterablesEqual(_self.soldierIds, const []))
        'soldier-ids': _self.soldierIds.map((e) => e).toList(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

bool _$iterablesEqual<T>(Iterable<T>? iterable1, Iterable<T>? iterable2) {
  if (identical(iterable1, iterable2)) return true;
  if (iterable1 == null || iterable2 == null) return false;
  final iterator1 = iterable1.iterator;
  final iterator2 = iterable2.iterator;
  while (true) {
    final hasNext1 = iterator1.moveNext();
    final hasNext2 = iterator2.moveNext();
    if (hasNext1 != hasNext2) return false;
    if (!hasNext1) return true;
    if (iterator1.current != iterator2.current) return false;
  }
}

RouteBase get $habitTimerBattleRoute => GoRouteData.$route(
  path: '/habit-timer-battle/:habitId',
  name: 'HabitTimerBattlePage',
  factory: $HabitTimerBattleRoute._fromState,
);

mixin $HabitTimerBattleRoute on GoRouteData {
  static HabitTimerBattleRoute _fromState(GoRouterState state) =>
      HabitTimerBattleRoute(habitId: state.pathParameters['habitId']!);

  HabitTimerBattleRoute get _self => this as HabitTimerBattleRoute;

  @override
  String get location => GoRouteData.$location(
    '/habit-timer-battle/${Uri.encodeComponent(_self.habitId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $pvpBattleRoute => GoRouteData.$route(
  path: '/pvp-battle',
  name: 'PvpBattlePage',
  factory: $PvpBattleRoute._fromState,
);

mixin $PvpBattleRoute on GoRouteData {
  static PvpBattleRoute _fromState(GoRouterState state) => PvpBattleRoute(
    isArenaFight:
        _$convertMapValue(
          'is-arena-fight',
          state.uri.queryParameters,
          _$boolConverter,
        ) ??
        false,
  );

  PvpBattleRoute get _self => this as PvpBattleRoute;

  @override
  String get location => GoRouteData.$location(
    '/pvp-battle',
    queryParams: {
      if (_self.isArenaFight != false)
        'is-arena-fight': _self.isArenaFight.toString(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $accountRecoveryRoute => GoRouteData.$route(
  path: '/account-recovery',
  name: 'AccountRecoveryPage',
  factory: $AccountRecoveryRoute._fromState,
);

mixin $AccountRecoveryRoute on GoRouteData {
  static AccountRecoveryRoute _fromState(GoRouterState state) =>
      const AccountRecoveryRoute();

  @override
  String get location => GoRouteData.$location('/account-recovery');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $recoveryCodeDisplayRoute => GoRouteData.$route(
  path: '/recovery-code-display',
  name: 'RecoveryCodeDisplayPage',
  factory: $RecoveryCodeDisplayRoute._fromState,
);

mixin $RecoveryCodeDisplayRoute on GoRouteData {
  static RecoveryCodeDisplayRoute _fromState(GoRouterState state) =>
      const RecoveryCodeDisplayRoute();

  @override
  String get location => GoRouteData.$location('/recovery-code-display');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $appShellRoute => StatefulShellRouteData.$route(
  factory: $AppShellRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      navigatorKey: HabitsBranchData.$navigatorKey,
      initialLocation: HabitsBranchData.$initialLocation,
      observers: HabitsBranchData.$observers,
      routes: [
        GoRouteData.$route(
          path: '/habit-list',
          name: 'HabitListPage',
          factory: $HabitListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/modify-habit',
          name: 'ModifyHabitPage',
          factory: $ModifyHabitRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/search-icon',
          name: 'SearchIconPage',
          factory: $SearchIconRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/create-habit-unit',
          name: 'CreateHabitUnitPage',
          factory: $CreateHabitUnitRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/edit-habit-unit/:unitId',
          name: 'EditHabitUnitPage',
          factory: $EditHabitUnitRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/habit-repetition-setup',
          name: 'HabitRepetitionSetupPage',
          factory: $HabitRepetitionSetupRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/habit-detail/:habitId',
          name: 'HabitDetailPage',
          factory: $HabitDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/soldier-detail/:habitId',
          name: 'SoldierDetailPage',
          factory: $SoldierDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/habit-timer/:habitId',
          name: 'HabitTimerPage',
          factory: $HabitTimerRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/habit-log-list/:habitId',
          name: 'HabitLogListPage',
          factory: $HabitLogListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/habit-interval-list/:habitId',
          name: 'HabitIntervalListPage',
          factory: $HabitIntervalListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/premade-habit-list',
          name: 'PremadeHabitListPage',
          factory: $PremadeHabitListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/custom-premade-habit-list',
          name: 'CustomPremadeHabitListPage',
          factory: $CustomPremadeHabitListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/premade-habit-detail/:premadeHabitId',
          name: 'PremadeHabitDetailPage',
          factory: $PremadeHabitDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/habit-publish-page/:habitId',
          name: 'HabitPublishPage',
          factory: $HabitPublishRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      navigatorKey: TasksBranchData.$navigatorKey,
      initialLocation: TasksBranchData.$initialLocation,
      observers: TasksBranchData.$observers,
      routes: [
        GoRouteData.$route(
          path: '/tasks',
          name: 'TaskListPage',
          factory: $TaskListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/tasks-search',
          name: 'TaskSearchPage',
          factory: $TaskSearchRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/create-journal-entry',
          name: 'CreateJournalEntryPage',
          factory: $CreateJournalEntryRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/journal-entry-detail/:entryId',
          name: 'JournalEntryDetailPage',
          factory: $JournalEntryDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/projects',
          name: 'ProjectManagementPage',
          factory: $ProjectManagementRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/modify-project',
          name: 'ModifyProjectPage',
          factory: $ModifyProjectRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      navigatorKey: GoalsBranchData.$navigatorKey,
      initialLocation: GoalsBranchData.$initialLocation,
      observers: GoalsBranchData.$observers,
      routes: [
        GoRouteData.$route(
          path: '/goal-list',
          name: 'GoalListPage',
          factory: $GoalListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/goal-detail/:goalId',
          name: 'GoalDetailPage',
          factory: $GoalDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/infocard-detail/:infocardId',
          name: 'InfocardDetailPage',
          factory: $InfocardDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/premade-goal-list',
          name: 'PremadeGoalListPage',
          factory: $PremadeGoalListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/dungeon-detail/:dungeonId/:goalId',
          name: 'DungeonDetailPage',
          factory: $DungeonDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/custom-goal-settings/:goalId',
          name: 'CustomGoalSettingsPage',
          factory: $CustomGoalSettingsRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/premade-goal-detail/:premadeGoalId',
          name: 'PremadeGoalDetailPage',
          factory: $PremadeGoalDetailRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      navigatorKey: MenuBranchData.$navigatorKey,
      initialLocation: MenuBranchData.$initialLocation,
      observers: MenuBranchData.$observers,
      routes: [
        GoRouteData.$route(
          path: '/menu',
          name: 'MenuPage',
          factory: $MenuRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/all-journal-entries',
          name: 'AllJournalEntriesPage',
          factory: $AllJournalEntriesRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/achievements',
          name: 'AchievementListPage',
          factory: $AchievementListRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/achievement-detail/:definitionId',
          name: 'AchievementDetailPage',
          factory: $AchievementDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings',
          name: 'SettingsPage',
          factory: $SettingsRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings-appearance',
          name: 'SettingsAppearancePage',
          factory: $SettingsAppearanceRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings-notifications',
          name: 'SettingsNotificationsPage',
          factory: $SettingsNotificationsRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings-security',
          name: 'SettingsSecurityPage',
          factory: $SettingsSecurityRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings-recovery-code',
          name: 'SettingsRecoveryCodePage',
          factory: $SettingsRecoveryCodeRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/change-password',
          name: 'ChangePasswordPage',
          factory: $ChangePasswordRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/key-transfer-qr',
          name: 'KeyTransferQrPage',
          factory: $KeyTransferQrRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings-privacy',
          name: 'SettingsPrivacyPage',
          factory: $SettingsPrivacyRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings-support',
          name: 'SettingsSupportPage',
          factory: $SettingsSupportRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings-account',
          name: 'SettingsAccountPage',
          factory: $SettingsAccountRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/settings-sync',
          name: 'SettingsSyncPage',
          factory: $SettingsSyncRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/bug-report',
          name: 'BugReportPage',
          factory: $BugReportRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/adventure-board',
          name: 'AdventureBoardPage',
          factory: $AdventureBoardRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/adventure-quest-detail/:questId',
          name: 'AdventureQuestDetailPage',
          factory: $AdventureQuestDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/shop',
          name: 'ShopPage',
          factory: $ShopRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/wishlist/modify',
          name: 'ModifyWishlistItemPage',
          factory: $ModifyWishlistItemRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/wishlist/detail/:itemId',
          name: 'WishlistItemDetailPage',
          factory: $WishlistItemDetailRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/inventory',
          name: 'InventoryPage',
          factory: $InventoryRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/equipment',
          name: 'EquipmentPage',
          factory: $EquipmentRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/arena',
          name: 'ArenaPage',
          factory: $ArenaRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/leaderboard',
          name: 'LeaderboardPage',
          factory: $LeaderboardRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/user-equipment/:userId',
          name: 'UserEquipmentPage',
          factory: $UserEquipmentRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/whats-new',
          name: 'WhatsNewPage',
          factory: $WhatsNewRoute._fromState,
        ),
        GoRouteData.$route(
          path: '/link-account',
          name: 'LinkAccountPage',
          factory: $LinkAccountRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $AppShellRouteExtension on AppShellRoute {
  static AppShellRoute _fromState(GoRouterState state) => const AppShellRoute();
}

mixin $HabitListRoute on GoRouteData {
  static HabitListRoute _fromState(GoRouterState state) =>
      const HabitListRoute();

  @override
  String get location => GoRouteData.$location('/habit-list');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ModifyHabitRoute on GoRouteData {
  static ModifyHabitRoute _fromState(GoRouterState state) => ModifyHabitRoute(
    existingHabitId: state.uri.queryParameters['existing-habit-id'],
    premadeHabitIdToUpdate:
        state.uri.queryParameters['premade-habit-id-to-update'],
    selectedIntervalType: _$convertMapValue(
      'selected-interval-type',
      state.uri.queryParameters,
      _$GoalIntervalTypeEnumMap._$fromName,
    ),
  );

  ModifyHabitRoute get _self => this as ModifyHabitRoute;

  @override
  String get location => GoRouteData.$location(
    '/modify-habit',
    queryParams: {
      if (_self.existingHabitId != null)
        'existing-habit-id': _self.existingHabitId,
      if (_self.premadeHabitIdToUpdate != null)
        'premade-habit-id-to-update': _self.premadeHabitIdToUpdate,
      if (_self.selectedIntervalType != null)
        'selected-interval-type':
            _$GoalIntervalTypeEnumMap[_self.selectedIntervalType!],
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$GoalIntervalTypeEnumMap = {
  GoalIntervalType.perDay: 'per-day',
  GoalIntervalType.perWeek: 'per-week',
  GoalIntervalType.perMonth: 'per-month',
};

mixin $SearchIconRoute on GoRouteData {
  static SearchIconRoute _fromState(GoRouterState state) => SearchIconRoute(
    currentIcon: _$HabitIconKeyEnumMap._$fromName(
      state.uri.queryParameters['current-icon']!,
    )!,
  );

  SearchIconRoute get _self => this as SearchIconRoute;

  @override
  String get location => GoRouteData.$location(
    '/search-icon',
    queryParams: {'current-icon': _$HabitIconKeyEnumMap[_self.currentIcon]},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$HabitIconKeyEnumMap = {
  HabitIconKey.water: 'water',
  HabitIconKey.sleep: 'sleep',
  HabitIconKey.workout: 'workout',
  HabitIconKey.running: 'running',
  HabitIconKey.cycling: 'cycling',
  HabitIconKey.swimming: 'swimming',
  HabitIconKey.yoga: 'yoga',
  HabitIconKey.meditation: 'meditation',
  HabitIconKey.heartPulse: 'heart-pulse',
  HabitIconKey.healthAndSafety: 'health-and-safety',
  HabitIconKey.weightScale: 'weight-scale',
  HabitIconKey.height: 'height',
  HabitIconKey.bloodPressure: 'blood-pressure',
  HabitIconKey.accessibility: 'accessibility',
  HabitIconKey.stretching: 'stretching',
  HabitIconKey.jumpRope: 'jump-rope',
  HabitIconKey.rowing: 'rowing',
  HabitIconKey.coffee: 'coffee',
  HabitIconKey.tea: 'tea',
  HabitIconKey.cooking: 'cooking',
  HabitIconKey.restaurant: 'restaurant',
  HabitIconKey.breakfast: 'breakfast',
  HabitIconKey.lunch: 'lunch',
  HabitIconKey.dinner: 'dinner',
  HabitIconKey.apple: 'apple',
  HabitIconKey.nutrition: 'nutrition',
  HabitIconKey.cake: 'cake',
  HabitIconKey.iceCream: 'ice-cream',
  HabitIconKey.localBar: 'local-bar',
  HabitIconKey.noDrinks: 'no-drinks',
  HabitIconKey.water2: 'water2',
  HabitIconKey.blender: 'blender',
  HabitIconKey.egg: 'egg',
  HabitIconKey.rice: 'rice',
  HabitIconKey.bakery: 'bakery',
  HabitIconKey.book: 'book',
  HabitIconKey.school: 'school',
  HabitIconKey.science: 'science',
  HabitIconKey.math: 'math',
  HabitIconKey.language: 'language',
  HabitIconKey.history: 'history',
  HabitIconKey.quiz: 'quiz',
  HabitIconKey.library: 'library',
  HabitIconKey.translate: 'translate',
  HabitIconKey.abc: 'abc',
  HabitIconKey.bookmarks: 'bookmarks',
  HabitIconKey.newspaper: 'newspaper',
  HabitIconKey.article: 'article',
  HabitIconKey.notebook: 'notebook',
  HabitIconKey.graduationCap: 'graduation-cap',
  HabitIconKey.microscope: 'microscope',
  HabitIconKey.biotech: 'biotech',
  HabitIconKey.work: 'work',
  HabitIconKey.calendar: 'calendar',
  HabitIconKey.timer: 'timer',
  HabitIconKey.checklist: 'checklist',
  HabitIconKey.email: 'email',
  HabitIconKey.meeting: 'meeting',
  HabitIconKey.presentation: 'presentation',
  HabitIconKey.task: 'task',
  HabitIconKey.laptop: 'laptop',
  HabitIconKey.desk: 'desk',
  HabitIconKey.schedule: 'schedule',
  HabitIconKey.analytics: 'analytics',
  HabitIconKey.dashboard: 'dashboard',
  HabitIconKey.clipboard: 'clipboard',
  HabitIconKey.buildCircle: 'build-circle',
  HabitIconKey.engineering: 'engineering',
  HabitIconKey.architecture: 'architecture',
  HabitIconKey.construction: 'construction',
  HabitIconKey.factory: 'factory',
  HabitIconKey.business: 'business',
  HabitIconKey.savings: 'savings',
  HabitIconKey.wallet: 'wallet',
  HabitIconKey.shopping: 'shopping',
  HabitIconKey.creditCard: 'credit-card',
  HabitIconKey.receipt: 'receipt',
  HabitIconKey.moneyOff: 'money-off',
  HabitIconKey.accountBalance: 'account-balance',
  HabitIconKey.investment: 'investment',
  HabitIconKey.currency: 'currency',
  HabitIconKey.percent: 'percent',
  HabitIconKey.sell: 'sell',
  HabitIconKey.priceCheck: 'price-check',
  HabitIconKey.phone: 'phone',
  HabitIconKey.chat: 'chat',
  HabitIconKey.people: 'people',
  HabitIconKey.family: 'family',
  HabitIconKey.friends: 'friends',
  HabitIconKey.volunteer: 'volunteer',
  HabitIconKey.handshake: 'handshake',
  HabitIconKey.diversity: 'diversity',
  HabitIconKey.groups: 'groups',
  HabitIconKey.forum: 'forum',
  HabitIconKey.socialMedia: 'social-media',
  HabitIconKey.share: 'share',
  HabitIconKey.connect: 'connect',
  HabitIconKey.waving: 'waving',
  HabitIconKey.personAdd: 'person-add',
  HabitIconKey.videocam: 'videocam',
  HabitIconKey.call: 'call',
  HabitIconKey.music: 'music',
  HabitIconKey.painting: 'painting',
  HabitIconKey.photography: 'photography',
  HabitIconKey.film: 'film',
  HabitIconKey.design: 'design',
  HabitIconKey.crafts: 'crafts',
  HabitIconKey.piano: 'piano',
  HabitIconKey.guitar: 'guitar',
  HabitIconKey.headphones: 'headphones',
  HabitIconKey.theater: 'theater',
  HabitIconKey.drawing: 'drawing',
  HabitIconKey.colorPalette: 'color-palette',
  HabitIconKey.brush: 'brush',
  HabitIconKey.sculpture: 'sculpture',
  HabitIconKey.movie: 'movie',
  HabitIconKey.podcast: 'podcast',
  HabitIconKey.radio: 'radio',
  HabitIconKey.singing: 'singing',
  HabitIconKey.dance: 'dance',
  HabitIconKey.cleaning: 'cleaning',
  HabitIconKey.gardening: 'gardening',
  HabitIconKey.petCare: 'pet-care',
  HabitIconKey.laundry: 'laundry',
  HabitIconKey.homeRepair: 'home-repair',
  HabitIconKey.home: 'home',
  HabitIconKey.kitchen: 'kitchen',
  HabitIconKey.bedroom: 'bedroom',
  HabitIconKey.bathroom: 'bathroom',
  HabitIconKey.trash: 'trash',
  HabitIconKey.recycling: 'recycling',
  HabitIconKey.iron: 'iron',
  HabitIconKey.vacuum: 'vacuum',
  HabitIconKey.mop: 'mop',
  HabitIconKey.key: 'key',
  HabitIconKey.lightbulb: 'lightbulb',
  HabitIconKey.fan: 'fan',
  HabitIconKey.thermostat: 'thermostat',
  HabitIconKey.furniture: 'furniture',
  HabitIconKey.journal: 'journal',
  HabitIconKey.gratitude: 'gratitude',
  HabitIconKey.mindfulness: 'mindfulness',
  HabitIconKey.prayer: 'prayer',
  HabitIconKey.spa: 'spa',
  HabitIconKey.selfCare: 'self-care',
  HabitIconKey.mood: 'mood',
  HabitIconKey.happy: 'happy',
  HabitIconKey.calm: 'calm',
  HabitIconKey.breathing: 'breathing',
  HabitIconKey.brain: 'brain',
  HabitIconKey.psychology: 'psychology',
  HabitIconKey.balance: 'balance',
  HabitIconKey.therapy: 'therapy',
  HabitIconKey.peace: 'peace',
  HabitIconKey.emoticon: 'emoticon',
  HabitIconKey.nightlight: 'nightlight',
  HabitIconKey.coding: 'coding',
  HabitIconKey.gaming: 'gaming',
  HabitIconKey.screenTime: 'screen-time',
  HabitIconKey.computer: 'computer',
  HabitIconKey.smartphone: 'smartphone',
  HabitIconKey.tablet: 'tablet',
  HabitIconKey.wifi: 'wifi',
  HabitIconKey.cloud: 'cloud',
  HabitIconKey.database: 'database',
  HabitIconKey.security: 'security',
  HabitIconKey.robot: 'robot',
  HabitIconKey.terminal: 'terminal',
  HabitIconKey.bug: 'bug',
  HabitIconKey.web: 'web',
  HabitIconKey.api: 'api',
  HabitIconKey.smartHome: 'smart-home',
  HabitIconKey.bluetooth: 'bluetooth',
  HabitIconKey.hiking: 'hiking',
  HabitIconKey.camping: 'camping',
  HabitIconKey.beach: 'beach',
  HabitIconKey.nature: 'nature',
  HabitIconKey.weather: 'weather',
  HabitIconKey.plant: 'plant',
  HabitIconKey.forest: 'forest',
  HabitIconKey.mountain: 'mountain',
  HabitIconKey.lake: 'lake',
  HabitIconKey.sunrise: 'sunrise',
  HabitIconKey.sunset: 'sunset',
  HabitIconKey.park: 'park',
  HabitIconKey.flower: 'flower',
  HabitIconKey.leaf: 'leaf',
  HabitIconKey.terrain: 'terrain',
  HabitIconKey.waves: 'waves',
  HabitIconKey.snow: 'snow',
  HabitIconKey.fire: 'fire',
  HabitIconKey.starOutdoors: 'star-outdoors',
  HabitIconKey.rainbow: 'rainbow',
  HabitIconKey.globe: 'globe',
  HabitIconKey.skincare: 'skincare',
  HabitIconKey.dental: 'dental',
  HabitIconKey.vitamins: 'vitamins',
  HabitIconKey.medicine: 'medicine',
  HabitIconKey.shower: 'shower',
  HabitIconKey.haircut: 'haircut',
  HabitIconKey.soap: 'soap',
  HabitIconKey.sunscreen: 'sunscreen',
  HabitIconKey.firstAid: 'first-aid',
  HabitIconKey.eyecare: 'eyecare',
  HabitIconKey.earcare: 'earcare',
  HabitIconKey.basketball: 'basketball',
  HabitIconKey.soccer: 'soccer',
  HabitIconKey.tennis: 'tennis',
  HabitIconKey.golf: 'golf',
  HabitIconKey.martialArts: 'martial-arts',
  HabitIconKey.skiing: 'skiing',
  HabitIconKey.skateboarding: 'skateboarding',
  HabitIconKey.surfing: 'surfing',
  HabitIconKey.baseball: 'baseball',
  HabitIconKey.football: 'football',
  HabitIconKey.volleyball: 'volleyball',
  HabitIconKey.cricket: 'cricket',
  HabitIconKey.hockey: 'hockey',
  HabitIconKey.tabletennis: 'tabletennis',
  HabitIconKey.bowling: 'bowling',
  HabitIconKey.archery: 'archery',
  HabitIconKey.fencing: 'fencing',
  HabitIconKey.horseRiding: 'horse-riding',
  HabitIconKey.rockClimbing: 'rock-climbing',
  HabitIconKey.scubaDiving: 'scuba-diving',
  HabitIconKey.driving: 'driving',
  HabitIconKey.walking: 'walking',
  HabitIconKey.biking: 'biking',
  HabitIconKey.publicTransit: 'public-transit',
  HabitIconKey.flight: 'flight',
  HabitIconKey.boat: 'boat',
  HabitIconKey.train: 'train',
  HabitIconKey.motorcycle: 'motorcycle',
  HabitIconKey.electricCar: 'electric-car',
  HabitIconKey.directions: 'directions',
  HabitIconKey.commute: 'commute',
  HabitIconKey.notes: 'notes',
  HabitIconKey.alarm: 'alarm',
  HabitIconKey.reminder: 'reminder',
  HabitIconKey.list: 'list',
  HabitIconKey.folder: 'folder',
  HabitIconKey.archive: 'archive',
  HabitIconKey.bookmark: 'bookmark',
  HabitIconKey.pin: 'pin',
  HabitIconKey.label: 'label',
  HabitIconKey.filter: 'filter',
  HabitIconKey.sort: 'sort',
  HabitIconKey.search: 'search',
  HabitIconKey.organize: 'organize',
  HabitIconKey.heart: 'heart',
  HabitIconKey.love: 'love',
  HabitIconKey.dating: 'dating',
  HabitIconKey.gift: 'gift',
  HabitIconKey.celebration: 'celebration',
  HabitIconKey.anniversary: 'anniversary',
  HabitIconKey.baby: 'baby',
  HabitIconKey.wedding: 'wedding',
  HabitIconKey.hug: 'hug',
  HabitIconKey.trophy: 'trophy',
  HabitIconKey.target: 'target',
  HabitIconKey.flag: 'flag',
  HabitIconKey.medal: 'medal',
  HabitIconKey.star: 'star',
  HabitIconKey.rocket: 'rocket',
  HabitIconKey.crown: 'crown',
  HabitIconKey.diamond: 'diamond',
  HabitIconKey.badge: 'badge',
  HabitIconKey.thumbsUp: 'thumbs-up',
  HabitIconKey.fireworks: 'fireworks',
  HabitIconKey.trending: 'trending',
  HabitIconKey.smile: 'smile',
  HabitIconKey.pets: 'pets',
  HabitIconKey.dog: 'dog',
  HabitIconKey.cat: 'cat',
  HabitIconKey.bird: 'bird',
  HabitIconKey.fish: 'fish',
  HabitIconKey.travel: 'travel',
  HabitIconKey.compass: 'compass',
  HabitIconKey.map: 'map',
  HabitIconKey.camera: 'camera',
  HabitIconKey.flashlight: 'flashlight',
  HabitIconKey.battery: 'battery',
  HabitIconKey.speed: 'speed',
  HabitIconKey.hourglass: 'hourglass',
  HabitIconKey.puzzle: 'puzzle',
  HabitIconKey.dice: 'dice',
  HabitIconKey.balloon: 'balloon',
  HabitIconKey.umbrella: 'umbrella',
  HabitIconKey.palette: 'palette',
  HabitIconKey.magnet: 'magnet',
};

mixin $CreateHabitUnitRoute on GoRouteData {
  static CreateHabitUnitRoute _fromState(GoRouterState state) =>
      const CreateHabitUnitRoute();

  @override
  String get location => GoRouteData.$location('/create-habit-unit');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $EditHabitUnitRoute on GoRouteData {
  static EditHabitUnitRoute _fromState(GoRouterState state) =>
      EditHabitUnitRoute(unitId: state.pathParameters['unitId']!);

  EditHabitUnitRoute get _self => this as EditHabitUnitRoute;

  @override
  String get location => GoRouteData.$location(
    '/edit-habit-unit/${Uri.encodeComponent(_self.unitId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $HabitRepetitionSetupRoute on GoRouteData {
  static HabitRepetitionSetupRoute _fromState(GoRouterState state) =>
      HabitRepetitionSetupRoute(
        intervalType: _$ShowHabitIntervalTypeEnumMap._$fromName(
          state.uri.queryParameters['interval-type']!,
        )!,
        selectedDays:
            state.uri.queryParametersAll['selected-days']
                ?.map(int.parse)
                .cast<int>()
                .toList() ??
            const [],
      );

  HabitRepetitionSetupRoute get _self => this as HabitRepetitionSetupRoute;

  @override
  String get location => GoRouteData.$location(
    '/habit-repetition-setup',
    queryParams: {
      'interval-type': _$ShowHabitIntervalTypeEnumMap[_self.intervalType],
      'selected-days': _self.selectedDays.map((e) => e.toString()).toList(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$ShowHabitIntervalTypeEnumMap = {
  ShowHabitIntervalType.daily: 'daily',
  ShowHabitIntervalType.monthly: 'monthly',
};

mixin $HabitDetailRoute on GoRouteData {
  static HabitDetailRoute _fromState(GoRouterState state) =>
      HabitDetailRoute(habitId: state.pathParameters['habitId']!);

  HabitDetailRoute get _self => this as HabitDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/habit-detail/${Uri.encodeComponent(_self.habitId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SoldierDetailRoute on GoRouteData {
  static SoldierDetailRoute _fromState(GoRouterState state) =>
      SoldierDetailRoute(habitId: state.pathParameters['habitId']!);

  SoldierDetailRoute get _self => this as SoldierDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/soldier-detail/${Uri.encodeComponent(_self.habitId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $HabitTimerRoute on GoRouteData {
  static HabitTimerRoute _fromState(GoRouterState state) =>
      HabitTimerRoute(habitId: state.pathParameters['habitId']!);

  HabitTimerRoute get _self => this as HabitTimerRoute;

  @override
  String get location => GoRouteData.$location(
    '/habit-timer/${Uri.encodeComponent(_self.habitId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $HabitLogListRoute on GoRouteData {
  static HabitLogListRoute _fromState(GoRouterState state) =>
      HabitLogListRoute(habitId: state.pathParameters['habitId']!);

  HabitLogListRoute get _self => this as HabitLogListRoute;

  @override
  String get location => GoRouteData.$location(
    '/habit-log-list/${Uri.encodeComponent(_self.habitId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $HabitIntervalListRoute on GoRouteData {
  static HabitIntervalListRoute _fromState(GoRouterState state) =>
      HabitIntervalListRoute(habitId: state.pathParameters['habitId']!);

  HabitIntervalListRoute get _self => this as HabitIntervalListRoute;

  @override
  String get location => GoRouteData.$location(
    '/habit-interval-list/${Uri.encodeComponent(_self.habitId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PremadeHabitListRoute on GoRouteData {
  static PremadeHabitListRoute _fromState(GoRouterState state) =>
      const PremadeHabitListRoute();

  @override
  String get location => GoRouteData.$location('/premade-habit-list');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $CustomPremadeHabitListRoute on GoRouteData {
  static CustomPremadeHabitListRoute _fromState(GoRouterState state) =>
      const CustomPremadeHabitListRoute();

  @override
  String get location => GoRouteData.$location('/custom-premade-habit-list');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PremadeHabitDetailRoute on GoRouteData {
  static PremadeHabitDetailRoute _fromState(GoRouterState state) =>
      PremadeHabitDetailRoute(
        premadeHabitId: state.pathParameters['premadeHabitId']!,
        isFromCache: _$boolConverter(
          state.uri.queryParameters['is-from-cache']!,
        ),
        linkToGoalId: state.uri.queryParameters['link-to-goal-id'],
      );

  PremadeHabitDetailRoute get _self => this as PremadeHabitDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/premade-habit-detail/${Uri.encodeComponent(_self.premadeHabitId)}',
    queryParams: {
      'is-from-cache': _self.isFromCache.toString(),
      if (_self.linkToGoalId != null) 'link-to-goal-id': _self.linkToGoalId,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $HabitPublishRoute on GoRouteData {
  static HabitPublishRoute _fromState(GoRouterState state) =>
      HabitPublishRoute(habitId: state.pathParameters['habitId']!);

  HabitPublishRoute get _self => this as HabitPublishRoute;

  @override
  String get location => GoRouteData.$location(
    '/habit-publish-page/${Uri.encodeComponent(_self.habitId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TaskListRoute on GoRouteData {
  static TaskListRoute _fromState(GoRouterState state) => const TaskListRoute();

  @override
  String get location => GoRouteData.$location('/tasks');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TaskSearchRoute on GoRouteData {
  static TaskSearchRoute _fromState(GoRouterState state) => TaskSearchRoute(
    isSelectionMode: _$boolConverter(
      state.uri.queryParameters['is-selection-mode']!,
    ),
  );

  TaskSearchRoute get _self => this as TaskSearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/tasks-search',
    queryParams: {'is-selection-mode': _self.isSelectionMode.toString()},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $CreateJournalEntryRoute on GoRouteData {
  static CreateJournalEntryRoute _fromState(GoRouterState state) =>
      CreateJournalEntryRoute(
        periodType: state.uri.queryParameters['period-type']!,
        periodStart: state.uri.queryParameters['period-start']!,
        purpose: state.uri.queryParameters['purpose'],
        goalId: state.uri.queryParameters['goal-id'],
      );

  CreateJournalEntryRoute get _self => this as CreateJournalEntryRoute;

  @override
  String get location => GoRouteData.$location(
    '/create-journal-entry',
    queryParams: {
      'period-type': _self.periodType,
      'period-start': _self.periodStart,
      if (_self.purpose != null) 'purpose': _self.purpose,
      if (_self.goalId != null) 'goal-id': _self.goalId,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $JournalEntryDetailRoute on GoRouteData {
  static JournalEntryDetailRoute _fromState(GoRouterState state) =>
      JournalEntryDetailRoute(entryId: state.pathParameters['entryId']!);

  JournalEntryDetailRoute get _self => this as JournalEntryDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/journal-entry-detail/${Uri.encodeComponent(_self.entryId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ProjectManagementRoute on GoRouteData {
  static ProjectManagementRoute _fromState(GoRouterState state) =>
      const ProjectManagementRoute();

  @override
  String get location => GoRouteData.$location('/projects');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ModifyProjectRoute on GoRouteData {
  static ModifyProjectRoute _fromState(GoRouterState state) =>
      ModifyProjectRoute(projectId: state.uri.queryParameters['project-id']);

  ModifyProjectRoute get _self => this as ModifyProjectRoute;

  @override
  String get location => GoRouteData.$location(
    '/modify-project',
    queryParams: {if (_self.projectId != null) 'project-id': _self.projectId},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $GoalListRoute on GoRouteData {
  static GoalListRoute _fromState(GoRouterState state) => const GoalListRoute();

  @override
  String get location => GoRouteData.$location('/goal-list');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $GoalDetailRoute on GoRouteData {
  static GoalDetailRoute _fromState(GoRouterState state) =>
      GoalDetailRoute(goalId: state.pathParameters['goalId']!);

  GoalDetailRoute get _self => this as GoalDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/goal-detail/${Uri.encodeComponent(_self.goalId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $InfocardDetailRoute on GoRouteData {
  static InfocardDetailRoute _fromState(GoRouterState state) =>
      InfocardDetailRoute(infocardId: state.pathParameters['infocardId']!);

  InfocardDetailRoute get _self => this as InfocardDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/infocard-detail/${Uri.encodeComponent(_self.infocardId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PremadeGoalListRoute on GoRouteData {
  static PremadeGoalListRoute _fromState(GoRouterState state) =>
      const PremadeGoalListRoute();

  @override
  String get location => GoRouteData.$location('/premade-goal-list');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $DungeonDetailRoute on GoRouteData {
  static DungeonDetailRoute _fromState(GoRouterState state) =>
      DungeonDetailRoute(
        dungeonId: state.pathParameters['dungeonId']!,
        goalId: state.pathParameters['goalId']!,
      );

  DungeonDetailRoute get _self => this as DungeonDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/dungeon-detail/${Uri.encodeComponent(_self.dungeonId)}/${Uri.encodeComponent(_self.goalId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $CustomGoalSettingsRoute on GoRouteData {
  static CustomGoalSettingsRoute _fromState(GoRouterState state) =>
      CustomGoalSettingsRoute(goalId: state.pathParameters['goalId']!);

  CustomGoalSettingsRoute get _self => this as CustomGoalSettingsRoute;

  @override
  String get location => GoRouteData.$location(
    '/custom-goal-settings/${Uri.encodeComponent(_self.goalId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PremadeGoalDetailRoute on GoRouteData {
  static PremadeGoalDetailRoute _fromState(GoRouterState state) =>
      PremadeGoalDetailRoute(
        premadeGoalId: state.pathParameters['premadeGoalId']!,
      );

  PremadeGoalDetailRoute get _self => this as PremadeGoalDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/premade-goal-detail/${Uri.encodeComponent(_self.premadeGoalId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $MenuRoute on GoRouteData {
  static MenuRoute _fromState(GoRouterState state) => const MenuRoute();

  @override
  String get location => GoRouteData.$location('/menu');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AllJournalEntriesRoute on GoRouteData {
  static AllJournalEntriesRoute _fromState(GoRouterState state) =>
      const AllJournalEntriesRoute();

  @override
  String get location => GoRouteData.$location('/all-journal-entries');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AchievementListRoute on GoRouteData {
  static AchievementListRoute _fromState(GoRouterState state) =>
      const AchievementListRoute();

  @override
  String get location => GoRouteData.$location('/achievements');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AchievementDetailRoute on GoRouteData {
  static AchievementDetailRoute _fromState(GoRouterState state) =>
      AchievementDetailRoute(
        definitionId: state.pathParameters['definitionId']!,
      );

  AchievementDetailRoute get _self => this as AchievementDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/achievement-detail/${Uri.encodeComponent(_self.definitionId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsRoute on GoRouteData {
  static SettingsRoute _fromState(GoRouterState state) => const SettingsRoute();

  @override
  String get location => GoRouteData.$location('/settings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsAppearanceRoute on GoRouteData {
  static SettingsAppearanceRoute _fromState(GoRouterState state) =>
      const SettingsAppearanceRoute();

  @override
  String get location => GoRouteData.$location('/settings-appearance');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsNotificationsRoute on GoRouteData {
  static SettingsNotificationsRoute _fromState(GoRouterState state) =>
      const SettingsNotificationsRoute();

  @override
  String get location => GoRouteData.$location('/settings-notifications');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsSecurityRoute on GoRouteData {
  static SettingsSecurityRoute _fromState(GoRouterState state) =>
      const SettingsSecurityRoute();

  @override
  String get location => GoRouteData.$location('/settings-security');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsRecoveryCodeRoute on GoRouteData {
  static SettingsRecoveryCodeRoute _fromState(GoRouterState state) =>
      const SettingsRecoveryCodeRoute();

  @override
  String get location => GoRouteData.$location('/settings-recovery-code');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ChangePasswordRoute on GoRouteData {
  static ChangePasswordRoute _fromState(GoRouterState state) =>
      const ChangePasswordRoute();

  @override
  String get location => GoRouteData.$location('/change-password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $KeyTransferQrRoute on GoRouteData {
  static KeyTransferQrRoute _fromState(GoRouterState state) =>
      const KeyTransferQrRoute();

  @override
  String get location => GoRouteData.$location('/key-transfer-qr');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsPrivacyRoute on GoRouteData {
  static SettingsPrivacyRoute _fromState(GoRouterState state) =>
      const SettingsPrivacyRoute();

  @override
  String get location => GoRouteData.$location('/settings-privacy');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsSupportRoute on GoRouteData {
  static SettingsSupportRoute _fromState(GoRouterState state) =>
      const SettingsSupportRoute();

  @override
  String get location => GoRouteData.$location('/settings-support');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsAccountRoute on GoRouteData {
  static SettingsAccountRoute _fromState(GoRouterState state) =>
      const SettingsAccountRoute();

  @override
  String get location => GoRouteData.$location('/settings-account');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsSyncRoute on GoRouteData {
  static SettingsSyncRoute _fromState(GoRouterState state) =>
      const SettingsSyncRoute();

  @override
  String get location => GoRouteData.$location('/settings-sync');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $BugReportRoute on GoRouteData {
  static BugReportRoute _fromState(GoRouterState state) =>
      const BugReportRoute();

  @override
  String get location => GoRouteData.$location('/bug-report');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AdventureBoardRoute on GoRouteData {
  static AdventureBoardRoute _fromState(GoRouterState state) =>
      const AdventureBoardRoute();

  @override
  String get location => GoRouteData.$location('/adventure-board');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AdventureQuestDetailRoute on GoRouteData {
  static AdventureQuestDetailRoute _fromState(GoRouterState state) =>
      AdventureQuestDetailRoute(
        questId: state.pathParameters['questId']!,
        viewState: _$QuestViewStateEnumMap._$fromName(
          state.uri.queryParameters['view-state']!,
        )!,
      );

  AdventureQuestDetailRoute get _self => this as AdventureQuestDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/adventure-quest-detail/${Uri.encodeComponent(_self.questId)}',
    queryParams: {'view-state': _$QuestViewStateEnumMap[_self.viewState]},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$QuestViewStateEnumMap = {
  QuestViewState.locked: 'locked',
  QuestViewState.available: 'available',
  QuestViewState.blockedByActive: 'blocked-by-active',
  QuestViewState.timerRunning: 'timer-running',
  QuestViewState.readyToFight: 'ready-to-fight',
  QuestViewState.completed: 'completed',
  QuestViewState.defeated: 'defeated',
};

mixin $ShopRoute on GoRouteData {
  static ShopRoute _fromState(GoRouterState state) => const ShopRoute();

  @override
  String get location => GoRouteData.$location('/shop');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ModifyWishlistItemRoute on GoRouteData {
  static ModifyWishlistItemRoute _fromState(GoRouterState state) =>
      ModifyWishlistItemRoute(
        existingItemId: state.uri.queryParameters['existing-item-id'],
      );

  ModifyWishlistItemRoute get _self => this as ModifyWishlistItemRoute;

  @override
  String get location => GoRouteData.$location(
    '/wishlist/modify',
    queryParams: {
      if (_self.existingItemId != null)
        'existing-item-id': _self.existingItemId,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WishlistItemDetailRoute on GoRouteData {
  static WishlistItemDetailRoute _fromState(GoRouterState state) =>
      WishlistItemDetailRoute(itemId: state.pathParameters['itemId']!);

  WishlistItemDetailRoute get _self => this as WishlistItemDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/wishlist/detail/${Uri.encodeComponent(_self.itemId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $InventoryRoute on GoRouteData {
  static InventoryRoute _fromState(GoRouterState state) =>
      const InventoryRoute();

  @override
  String get location => GoRouteData.$location('/inventory');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $EquipmentRoute on GoRouteData {
  static EquipmentRoute _fromState(GoRouterState state) =>
      const EquipmentRoute();

  @override
  String get location => GoRouteData.$location('/equipment');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ArenaRoute on GoRouteData {
  static ArenaRoute _fromState(GoRouterState state) => const ArenaRoute();

  @override
  String get location => GoRouteData.$location('/arena');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $LeaderboardRoute on GoRouteData {
  static LeaderboardRoute _fromState(GoRouterState state) =>
      const LeaderboardRoute();

  @override
  String get location => GoRouteData.$location('/leaderboard');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $UserEquipmentRoute on GoRouteData {
  static UserEquipmentRoute _fromState(GoRouterState state) =>
      UserEquipmentRoute(userId: state.pathParameters['userId']!);

  UserEquipmentRoute get _self => this as UserEquipmentRoute;

  @override
  String get location => GoRouteData.$location(
    '/user-equipment/${Uri.encodeComponent(_self.userId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $WhatsNewRoute on GoRouteData {
  static WhatsNewRoute _fromState(GoRouterState state) => const WhatsNewRoute();

  @override
  String get location => GoRouteData.$location('/whats-new');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $LinkAccountRoute on GoRouteData {
  static LinkAccountRoute _fromState(GoRouterState state) =>
      const LinkAccountRoute();

  @override
  String get location => GoRouteData.$location('/link-account');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
