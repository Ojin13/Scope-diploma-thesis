import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/scope_core.dart';

// Debug mode uses DebugAnalyticsProvider (console only), release uses
// Firebase.
@module
abstract class AnalyticsModule {
  @lazySingleton
  AnalyticsProvider provideAnalyticsProvider() {
    if (kDebugMode) {
      return DebugAnalyticsProvider();
    }
    return FirebaseAnalyticsProvider();
  }
}
