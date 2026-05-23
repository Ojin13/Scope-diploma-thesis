part of '../typed_routes.dart';

// Firebase authed but PostAuthSetupService hasn't finished creating the
// local user / saving the encryption key. Guards hold redirects until this
// clears.
bool _isAuthSetupInFlight() => getIt<AuthBloc>().state.isAuthSetupInProgress;

// True during reInitializeApp teardown (reset, account deletion). Checked
// FIRST so the interim signed-out state doesn't route to AuthRoute before
// reInit rebuilds.
bool _isAppTeardownInFlight() =>
    getIt<AuthBloc>().state.isAppTeardownInProgress;

// After a remote-reset teardown, the first authed redirect routes to
// PostRecoverySync so the user sees a sync screen while fresh state pulls.
// Flag clears on read - subsequent redirects fall through.
String? _postResetSyncRedirect() {
  final holder = getIt<PendingPostResetSyncHolder>();
  if (!holder.isPending) {
    return null;
  }
  holder.clearPendingFlag();
  return const PostRecoverySyncRoute(isRecovery: true).location;
}

// Requires authenticated user with encryption key ready. Used by most routes.
abstract class AuthRequiredRouteData extends GoRouteData {
  const AuthRequiredRouteData();

  // Returns a redirect location or null if access is allowed.
  static String? guard({
    bool allowAnonUsers = true,
    bool checkEncryptionKey = true,
    bool checkAvatarClass = true,
  }) {
    // Teardown hold runs first - before the null-user check - because
    // delete flows sign Firebase out, flipping `currentUser` to null. The
    // loader must win over the AuthRoute redirect until reInit lands.
    if (_isAppTeardownInFlight()) {
      return const LoadingRoute().location;
    }

    final currentUser = CurrentUserService.getCurrentUserStatic();

    if (currentUser == null) {
      final hasCompletedOnboarding =
          getIt<SettingsService>().currentSettings.hasCompletedOnboarding;
      if (!hasCompletedOnboarding) {
        return const OnboardingRoute().location;
      }
      return const AuthRoute().location;
    }

    if (_isAuthSetupInFlight()) {
      return null;
    }

    // Remote-reset landing: route to the sync page before any encryption /
    // avatar / home decision - those checks are irrelevant here (keys are
    // preserved, avatar survives, home would flash empty).
    final postResetRedirect = _postResetSyncRedirect();
    if (postResetRedirect != null) {
      return postResetRedirect;
    }

    if (!allowAnonUsers && currentUser.isAnonymous) {
      return const AuthRoute().location;
    }

    // Check encryption key status for non-anonymous users
    if (checkEncryptionKey && !currentUser.isAnonymous) {
      final authBloc = getIt<AuthBloc>();
      if (authBloc.state.encryptionKeyStatus ==
          EncryptionKeyStatus.needsRecovery) {
        return const KeyRecoveryRoute().location;
      }
    }

    // Check avatar class selection - all users must pick a class. If the
    // local appUser hasn't loaded yet for a non-anonymous Firebase user,
    // hold rather than fall through (defensive - registering check above
    // should normally cover this).
    if (checkAvatarClass) {
      final appUser = getIt<AuthBloc>().state.currentUser;
      if (appUser == null && !currentUser.isAnonymous) {
        return null;
      }
      if (appUser != null && appUser.avatarClass == null) {
        return const AvatarClassSelectionRoute().location;
      }
    }

    return null;
  }

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) =>
      guard();
}

// Requires auth but skips encryption key and avatar class checks. Used by
// key transfer, recovery, and class selection where the user needs access
// before those setup steps. When the key becomes ready, redirects out so
// the user leaves the recovery flow automatically.
abstract class AuthNoEncryptionRouteData extends GoRouteData {
  const AuthNoEncryptionRouteData();

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    final baseRedirect = AuthRequiredRouteData.guard(
      checkEncryptionKey: false,
      checkAvatarClass: false,
    );
    if (baseRedirect != null) {
      return baseRedirect;
    }

    // Once the encryption key is ready, redirect to the setup/sync page.
    // For key recovery flows the page syncs encrypted data; for new
    // registrations it just shows a brief setup screen.
    final authBloc = getIt<AuthBloc>();
    if (authBloc.state.encryptionKeyStatus == EncryptionKeyStatus.ready) {
      return const PostRecoverySyncRoute(isRecovery: true).location;
    }

    return null;
  }
}

// Only accessible when NOT authenticated. Login, register, forgot password.
abstract class PublicOnlyRouteData extends GoRouteData {
  const PublicOnlyRouteData();

  static String? guard() {
    // Same top-priority teardown hold as `AuthRequiredRouteData.guard` -
    // if a delete flow is mid-signout, the user shouldn't briefly land on
    // login before reInit takes over.
    if (_isAppTeardownInFlight()) {
      return const LoadingRoute().location;
    }

    final currentUser = CurrentUserService.getCurrentUserStatic();

    if (currentUser != null) {
      if (_isAuthSetupInFlight()) {
        return null;
      }
      return const HabitListRoute().location;
    }
    return null;
  }

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) =>
      guard();
}

// Only accessible while onboarding is incomplete.
abstract class OnboardingGateRouteData extends GoRouteData {
  const OnboardingGateRouteData();

  static String? guard() {
    if (_isAppTeardownInFlight()) {
      return const LoadingRoute().location;
    }

    final hasCompletedOnboarding =
        getIt<SettingsService>().currentSettings.hasCompletedOnboarding;

    if (hasCompletedOnboarding) {
      final currentUser = CurrentUserService.getCurrentUserStatic();
      if (currentUser != null) {
        if (_isAuthSetupInFlight()) {
          return null;
        }
        final postResetRedirect = _postResetSyncRedirect();
        if (postResetRedirect != null) {
          return postResetRedirect;
        }
        return const HabitListRoute().location;
      }
      return const AuthRoute().location;
    }

    return null;
  }

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) =>
      guard();
}
