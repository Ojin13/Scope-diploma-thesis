import 'package:flutter/widgets.dart';
import 'package:scope_core/services/analytics/analytics_config.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';

abstract class AnalyticsProvider {
  Future<void> initialize(AnalyticsConfig config);

  Future<void> logEvent(AnalyticsEvent event);

  Future<void> setUserId(String? userId);

  Future<void> setUserProperty({
    required String name,
    required String? value,
  });

  Future<void> setCollectionEnabled({required bool enabled});

  Future<void> resetData();

  // Each navigator needs its own observer, so this returns a fresh one every call.
  NavigatorObserver createObserver();
}
