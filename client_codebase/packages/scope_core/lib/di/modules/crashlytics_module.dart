import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/services/crashlytics/crashlytics_provider.dart';
import 'package:scope_core/services/crashlytics/providers/debug_crashlytics_provider.dart';
import 'package:scope_core/services/crashlytics/providers/firebase_crashlytics_provider.dart';

// Debug mode uses DebugCrashlyticsProvider (console only), release uses
// Firebase.
@module
abstract class CrashlyticsModule {
  @lazySingleton
  CrashlyticsProvider provideCrashlyticsProvider() {
    if (kDebugMode) {
      return DebugCrashlyticsProvider();
    }
    return FirebaseCrashlyticsProvider();
  }
}
