import 'package:flutter/foundation.dart';

class MockableDate {
  static DateTime Function()? _testLocalNow;
  static DateTime Function()? _testUtcNow;

  static DateTime localNow() {
    return _testLocalNow?.call() ?? DateTime.now();
  }

  // Used for sync
  static DateTime utcNow() {
    return _testUtcNow?.call() ?? DateTime.now().toUtc();
  }

  @visibleForTesting
  static void setTestNow(DateTime date) {
    _testLocalNow = () => date;
    _testUtcNow = () => date.toUtc();
  }

  @visibleForTesting
  static void resetTestNow() {
    _testLocalNow = null;
    _testUtcNow = null;
  }
}
