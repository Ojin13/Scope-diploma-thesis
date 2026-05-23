import 'package:flutter/widgets.dart';
import 'package:scope_core/services/logger_service.dart';

// Logs route changes to the file logger.
class NavigationLogObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final name = _routeName(route);
    if (name != null) {
      LoggerService.logDebug('[NAV] Push: $name');
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final to = _routeName(previousRoute);
    if (to != null) {
      LoggerService.logDebug('[NAV] Pop to: $to');
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final name = _routeName(newRoute);
    if (name != null) {
      LoggerService.logDebug('[NAV] Replace: $name');
    }
  }

  String? _routeName(Route<dynamic>? route) {
    return route?.settings.name;
  }
}
