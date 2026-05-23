part of '../typed_routes.dart';

// These routes are outside of the main branches (goals, habits, tasks, menu)
// Meaning they are outside of TabbedScaffold.

// ----------- Force Update Page -----------
@TypedGoRoute<ForceUpdateRoute>(path: '/force-update', name: 'force-update')
class ForceUpdateRoute extends GoRouteData with $ForceUpdateRoute {
  const ForceUpdateRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ForceUpdatePage();
}

// ----------- Loading Page -----------
// Loader shown during app-teardown (reset, account deletion) until
// reInitializeApp rebuilds the router. Auth guards redirect here so the
// user doesn't see the source page with wiped state.
@TypedGoRoute<LoadingRoute>(path: '/loading', name: 'LoadingPage')
class LoadingRoute extends GoRouteData with $LoadingRoute {
  const LoadingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const LoadingPage();
}

// ----------- Onboarding Checklist Page -----------
@TypedGoRoute<ChecklistRoute>(path: '/checklist', name: 'ChecklistPage')
class ChecklistRoute extends AuthRequiredRouteData with $ChecklistRoute {
  const ChecklistRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ChecklistPage();
}

// ----------- Checklist Item Detail Page -----------
@TypedGoRoute<ChecklistItemDetailRoute>(
  path: '/checklist-item-detail/:itemType',
  name: 'ChecklistItemDetailPage',
)
class ChecklistItemDetailRoute extends AuthRequiredRouteData
    with $ChecklistItemDetailRoute {
  const ChecklistItemDetailRoute({required this.itemType});

  final String itemType;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final parsedType = ChecklistItemType.values
        .where((type) => type.name == itemType)
        .firstOrNull;

    if (parsedType == null) {
      return const RouteErrorPage();
    }

    return ChecklistItemDetailPage(itemType: parsedType);
  }
}

// ----------- Onboarding Page -----------
@TypedGoRoute<OnboardingRoute>(path: '/onboarding', name: 'OnboardingPage')
class OnboardingRoute extends OnboardingGateRouteData with $OnboardingRoute {
  const OnboardingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const OnboardingPage();
}

// ----------- Auth Page (Login / Register) -----------
@TypedGoRoute<AuthRoute>(path: '/auth', name: 'AuthPage')
class AuthRoute extends PublicOnlyRouteData with $AuthRoute {
  const AuthRoute({this.mode = AuthFormMode.login});

  final AuthFormMode mode;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      AuthPage(initialMode: mode);
}

// ----------- Forgot Page -----------
@TypedGoRoute<ForgotPasswordRoute>(
  path: '/forgot-password',
  name: 'ForgotPasswordPage',
)
class ForgotPasswordRoute extends PublicOnlyRouteData
    with $ForgotPasswordRoute {
  const ForgotPasswordRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ForgotPasswordPage();
}

// ----------- Key Recovery Page -----------
@TypedGoRoute<KeyRecoveryRoute>(path: '/key-recovery', name: 'KeyRecoveryPage')
class KeyRecoveryRoute extends AuthNoEncryptionRouteData
    with $KeyRecoveryRoute {
  const KeyRecoveryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const KeyRecoveryPage();
}

// ----------- QR Scanner Page -----------
@TypedGoRoute<QrScannerRoute>(path: '/qr-scanner', name: 'QrScannerPage')
class QrScannerRoute extends AuthNoEncryptionRouteData with $QrScannerRoute {
  const QrScannerRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const QrScannerPage();
}

// ----------- Encryption Key Pin Page -----------
@TypedGoRoute<EncryptionKeyPinEntryRoute>(
  path: '/encryption-key-pin-entry',
  name: 'EncryptionKeyPinEntryPage',
)
class EncryptionKeyPinEntryRoute extends AuthNoEncryptionRouteData
    with $EncryptionKeyPinEntryRoute {
  const EncryptionKeyPinEntryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const EncryptionKeyPinEntryPage();
}

// ----------- Recovery Code Entry Page -----------
@TypedGoRoute<RecoveryCodeEntryRoute>(
  path: '/recovery-code-entry',
  name: 'RecoveryCodeEntryPage',
)
class RecoveryCodeEntryRoute extends AuthNoEncryptionRouteData
    with $RecoveryCodeEntryRoute {
  const RecoveryCodeEntryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const RecoveryCodeEntryPage();
}

// ----------- Post Recovery Sync Page -----------
@TypedGoRoute<PostRecoverySyncRoute>(
  path: '/post-recovery-sync',
  name: 'PostRecoverySyncPage',
)
class PostRecoverySyncRoute extends GoRouteData with $PostRecoverySyncRoute {
  const PostRecoverySyncRoute({this.isRecovery = false});

  final bool isRecovery;

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    final currentUser = CurrentUserService.getCurrentUserStatic();
    if (currentUser == null) {
      return const AuthRoute().location;
    }
    return null;
  }

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      PostRecoverySyncPage(isRecovery: isRecovery);
}

// ----------- Avatar Class Selection Page -----------
@TypedGoRoute<AvatarClassSelectionRoute>(
  path: '/avatar-class-selection',
  name: 'AvatarClassSelectionPage',
)
class AvatarClassSelectionRoute extends AuthNoEncryptionRouteData
    with $AvatarClassSelectionRoute {
  const AvatarClassSelectionRoute();

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    // Run the base auth guard but skip avatar class check (we ARE the class
    // selection page - checking would cause an infinite redirect loop).
    final baseRedirect = AuthRequiredRouteData.guard(
      checkEncryptionKey: false,
      checkAvatarClass: false,
    );
    if (baseRedirect != null) {
      return baseRedirect;
    }

    // If the user already has a class, redirect to home - class selection
    // is a one-time setup and should not be revisitable.
    final appUser = getIt<AuthBloc>().state.currentUser;
    if (appUser != null && appUser.avatarClass != null) {
      return const HabitListRoute().location;
    }

    return null;
  }

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AvatarClassSelectionPage();
}

// ----------- Notification Permission Page -----------
@TypedGoRoute<NotificationPermissionRoute>(
  path: '/notification-permission',
  name: 'NotificationPermissionPage',
)
class NotificationPermissionRoute extends AuthNoEncryptionRouteData
    with $NotificationPermissionRoute {
  const NotificationPermissionRoute();

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    // Run the base auth guard but skip encryption / avatar class checks and
    // the parent's "encryption-key-ready → PostRecoverySync" redirect. Post-
    // registration users land here with their key already ready on purpose -
    // that's not a reason to bounce them out.
    return AuthRequiredRouteData.guard(
      checkEncryptionKey: false,
      checkAvatarClass: false,
    );
  }

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationPermissionPage();
}

// ----------- Goal Creation Wizard Page -----------
@TypedGoRoute<GoalCreationWizardRoute>(
  path: '/goals/create-wizard',
  name: 'GoalCreationWizard',
)
class GoalCreationWizardRoute extends AuthRequiredRouteData
    with $GoalCreationWizardRoute {
  const GoalCreationWizardRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const GoalCreationWizardPage();
}

// ----------- Guided Journal Entry Page -----------
@TypedGoRoute<GuidedJournalEntryRoute>(
  path: '/guided-journal-entry/:questionSetId/:periodType/:periodStart',
  name: 'GuidedJournalEntryPage',
)
class GuidedJournalEntryRoute extends AuthRequiredRouteData
    with $GuidedJournalEntryRoute {
  const GuidedJournalEntryRoute({
    required this.questionSetId,
    required this.periodType,
    required this.periodStart,
    this.goalId,
    this.entryId,
    this.purpose,
  });

  GuidedJournalEntryRoute.fromTimePeriod({
    required this.questionSetId,
    required TimePeriod timePeriod,
    this.goalId,
    this.entryId,
    JournalEntryPurpose? purpose,
  }) : periodType = timePeriod.timePeriodType.name,
       periodStart = timePeriod.timeValue.toDateString(),
       purpose = purpose?.name;

  final String questionSetId;
  final String periodType;
  final String periodStart;
  final String? goalId;
  final String? entryId;
  final String? purpose;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return GuidedJournalEntryPage(
      questionSetId: questionSetId,
      timePeriod: TimePeriod.fromRouteParams(
        periodType: periodType,
        periodStart: periodStart,
      ),
      goalId: goalId,
      entryId: entryId,
      purpose: purpose != null
          ? JournalEntryPurpose.values.byName(purpose!)
          : null,
    );
  }
}

// ----------- Battle Page (Adventure / Dungeon) -----------
@TypedGoRoute<BattleRoute>(path: '/battle', name: 'BattlePage')
class BattleRoute extends AuthRequiredRouteData with $BattleRoute {
  const BattleRoute({
    this.questId,
    this.dungeonId,
    this.squadIndex,
    this.soldierIds = const [],
  });

  final String? questId;

  final String? dungeonId;

  final int? squadIndex;

  final List<String> soldierIds;

  @override
  Widget build(BuildContext context, GoRouterState state) => BattlePage(
    questId: questId,
    dungeonId: dungeonId,
    squadIndex: squadIndex,
    soldierIds: soldierIds,
  );
}

// ----------- Habit Timer Battle Page -----------
@TypedGoRoute<HabitTimerBattleRoute>(
  path: '/habit-timer-battle/:habitId',
  name: 'HabitTimerBattlePage',
)
class HabitTimerBattleRoute extends AuthRequiredRouteData
    with $HabitTimerBattleRoute {
  const HabitTimerBattleRoute({required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      HabitTimerBattlePage(habitId: habitId);
}

// ----------- PvP Battle Page -----------
@TypedGoRoute<PvpBattleRoute>(path: '/pvp-battle', name: 'PvpBattlePage')
class PvpBattleRoute extends AuthRequiredRouteData with $PvpBattleRoute {
  const PvpBattleRoute({this.isArenaFight = false});

  final bool isArenaFight;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final opponent = getIt<ArenaOpponentHolder>().opponent;
    if (opponent == null) {
      return const RouteErrorPage();
    }
    return PvpBattlePage(opponent: opponent, isArenaFight: isArenaFight);
  }
}

// ----------- Account Recovery Page -----------
@TypedGoRoute<AccountRecoveryRoute>(
  path: '/account-recovery',
  name: 'AccountRecoveryPage',
)
class AccountRecoveryRoute extends GoRouteData with $AccountRecoveryRoute {
  const AccountRecoveryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AccountRecoveryPage();
}

// ----------- Recovery Code Display Page -----------
@TypedGoRoute<RecoveryCodeDisplayRoute>(
  path: '/recovery-code-display',
  name: 'RecoveryCodeDisplayPage',
)
class RecoveryCodeDisplayRoute extends AuthNoEncryptionRouteData
    with $RecoveryCodeDisplayRoute {
  const RecoveryCodeDisplayRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const RecoveryCodeDisplayPage();
}
