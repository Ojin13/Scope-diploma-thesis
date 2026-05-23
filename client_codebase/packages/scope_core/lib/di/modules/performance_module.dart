import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/services/performance/performance_provider.dart';
import 'package:scope_core/services/performance/providers/debug_performance_provider.dart';
import 'package:scope_core/services/performance/providers/firebase_performance_provider.dart';

// Picks the performance provider based on build mode.
// Debug gets the console-only provider, release gets Firebase.
@module
abstract class PerformanceModule {
  @lazySingleton
  PerformanceProvider providePerformanceProvider() {
    if (kDebugMode) {
      return DebugPerformanceProvider(allowLogging: false);
    }
    return FirebasePerformanceProvider();
  }
}
