import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/navigation_log_observer.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/version_check_service.dart';
import 'package:scope/app/ui/pages/route_error_page.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_core/layers/domain/models/version_check/version_check_result.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/settings_service.dart';

class AppRouter {
  static var _mainNavigatorKey = GlobalKey<NavigatorState>();
  static var _habitsNavigatorKey = GlobalKey<NavigatorState>();
  static var _tasksNavigatorKey = GlobalKey<NavigatorState>();
  static var _goalNavigatorKey = GlobalKey<NavigatorState>();
  static var _menuNavigatorKey = GlobalKey<NavigatorState>();

  static BuildContext get rootContext => _mainNavigatorKey.currentContext!;

  static GlobalKey<NavigatorState> get habitsNavigatorKey =>
      _habitsNavigatorKey;
  static GlobalKey<NavigatorState> get tasksNavigatorKey => _tasksNavigatorKey;
  static GlobalKey<NavigatorState> get goalNavigatorKey => _goalNavigatorKey;
  static GlobalKey<NavigatorState> get menuNavigatorKey => _menuNavigatorKey;

  // Routes that don't require auth.
  static final Set<String> _publicPaths = {
    const ForceUpdateRoute().location,
    const OnboardingRoute().location,
    const AuthRoute().location,
    const ForgotPasswordRoute().location,
    const AccountRecoveryRoute().location,
  };

  // Mutable: reassigned by createRouter() during app reset.
  // ignore: prefer_const_declarations
  static GoRouter routerConfig = createRouter();

  // Fresh GoRouter with new navigator keys and current DI refs. Called on
  // startup and after app reset (logout/account deletion).
  static GoRouter createRouter() {
    // Create new navigator keys to reset navigation state
    // after logout/account deletion
    _mainNavigatorKey = GlobalKey<NavigatorState>();
    _habitsNavigatorKey = GlobalKey<NavigatorState>();
    _tasksNavigatorKey = GlobalKey<NavigatorState>();
    _goalNavigatorKey = GlobalKey<NavigatorState>();
    _menuNavigatorKey = GlobalKey<NavigatorState>();

    return routerConfig = GoRouter(
      navigatorKey: _mainNavigatorKey,
      initialLocation: _initialLocation,
      refreshListenable: Listenable.merge([
        GoRouterListenableStream(
          // Re-evaluate the route when auth state, encryption key status,
          // or onboarding completion changes
          Rx.merge([
            CurrentUserService.authStateChanges(),
            getIt<AuthBloc>().stream.map((s) => s.encryptionKeyStatus),
            getIt<AuthBloc>().stream.map((s) => s.currentUser),
            getIt<SettingsService>().settingsStream.map(
              (s) => s.hasCompletedOnboarding,
            ),
          ]),
        ),
        // Re-evaluate the route when recommended/minimal app version
        // in the remote config changes
        getIt<VersionCheckService>(),
      ]),
      redirect: _globalRedirect,
      observers: createObservers(),
      routes: $appRoutes,
      errorBuilder: (context, state) => const RouteErrorPage(),
    );
  }

  static String get _initialLocation {
    final result = getIt<VersionCheckService>().versionCheckResult;
    if (result != null && result.requirement == UpdateRequirement.forceUpdate) {
      return const ForceUpdateRoute().location;
    }
    return const HabitListRoute().location;
  }

  // Enforces force update and acts as an auth safety net on every nav.
  static String? _globalRedirect(
    BuildContext context,
    GoRouterState state,
  ) {
    final result = getIt<VersionCheckService>().versionCheckResult;
    final isOnForceUpdatePage =
        state.matchedLocation == const ForceUpdateRoute().location;

    // If force update is required, redirect to force update page
    if (result != null &&
        result.requirement == UpdateRequirement.forceUpdate &&
        !isOnForceUpdatePage) {
      return const ForceUpdateRoute().location;
    }

    // If no force update but somehow on force update page, redirect away
    if (isOnForceUpdatePage &&
        (result == null ||
            result.requirement != UpdateRequirement.forceUpdate)) {
      return const HabitListRoute().location;
    }

    // Safety net: ensure unauthenticated users can't access protected routes
    // even if a route forgets to extend the correct guard base class.
    if (!_publicPaths.contains(state.matchedLocation)) {
      final currentUser = CurrentUserService.getCurrentUserStatic();
      if (currentUser == null) {
        final hasCompletedOnboarding =
            getIt<SettingsService>().currentSettings.hasCompletedOnboarding;
        if (!hasCompletedOnboarding) {
          return const OnboardingRoute().location;
        }
        return const AuthRoute().location;
      }
    }

    final isOnAccountRecoveryPage =
        state.matchedLocation == const AccountRecoveryRoute().location;

    // Detect stuck state: Firebase user exists but no local DB user record,
    // and not in a transient auth operation (login/registration).
    final firebaseUser = CurrentUserService.getCurrentUserStatic();
    final authBloc = getIt<AuthBloc>();
    final authState = authBloc.state;
    final isUserStuck =
        firebaseUser != null &&
        authState.currentUser == null &&
        !authState.isAuthenticating &&
        !authState.isAuthSetupInProgress;

    if (isUserStuck && !isOnAccountRecoveryPage) {
      return const AccountRecoveryRoute().location;
    }

    // If user is no longer stuck but still on account recovery page,
    // redirect to home.
    if (!isUserStuck && isOnAccountRecoveryPage) {
      return const HabitListRoute().location;
    }

    return null;
  }

  static List<NavigatorObserver> createObservers() {
    return [
      getIt<AnalyticsService>().createObserver(),

      // Only for release builds to save navigation to the log file
      // for bug reports. In debug don't pollute the console.
      if (!kDebugMode) NavigationLogObserver(),
    ];
  }
}

// Converts a Stream to a ChangeNotifier for GoRouter's refreshListenable.
class GoRouterListenableStream extends ChangeNotifier {
  GoRouterListenableStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }
  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
