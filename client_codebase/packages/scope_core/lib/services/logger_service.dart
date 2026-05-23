import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:scope_core/services/crashlytics/crashlytics_service.dart';
import 'package:scope_core/services/file_log_output.dart';

class LoggerService {
  // Factory returns the single instance every call.
  factory LoggerService() {
    return _instance;
  }

  LoggerService._internal();
  static final LoggerService _instance = LoggerService._internal();

  // When true, all logging is suppressed. Auto-enabled under flutter test.
  @visibleForTesting
  static bool isTestMode = Platform.environment['FLUTTER_TEST'] == 'true';

  static final _consoleLogger = Logger(
    // iOS colors don't work: https://github.com/flutter/flutter/issues/64491
    printer: SimplePrinter(printTime: true, colors: !kIsWeb && !Platform.isIOS),
    // Only messages at or above this level are printed.
    // trace < debug < info < warning < error < wtf
    level: kDebugMode ? Level.trace : Level.warning,
  );

  // Initialized via initFileLogging.
  static Logger? _fileLogger;
  static FileLogOutput? _fileLogOutput;

  static CrashlyticsService? get _crashlyticsService {
    if (GetIt.instance.isRegistered<CrashlyticsService>()) {
      return GetIt.instance<CrashlyticsService>();
    }
    return null;
  }

  // File logging only runs in release. Debug builds use the console.
  static Future<void> initFileLogging() async {
    if (isTestMode || kDebugMode || _fileLogOutput != null) {
      return;
    }

    _fileLogOutput = await FileLogOutput.create();

    _fileLogger = Logger(
      // ProductionFilter checks level without assert, so it works in
      // release builds. DevelopmentFilter drops everything in release
      // because its assert block gets stripped.
      filter: ProductionFilter(),
      printer: SimplePrinter(printTime: true, colors: false),
      output: _fileLogOutput,
      // Keep debug and above in the file so bug reports stay useful.
      level: Level.debug,
    );
  }

  // Returns up to 500KB of the last 3 days of logs for bug reports.
  static Future<String> getRecentLogs() async {
    return await _fileLogOutput?.readRecentLogs() ?? '';
  }

  static void logError(
    String message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    if (isTestMode) return;
    final scrubbedMessage = scrubPii(message);
    final scrubbedError = error == null ? null : scrubPii(error.toString());
    _consoleLogger.e(
      scrubbedMessage,
      error: scrubbedError,
      stackTrace: stackTrace,
    );
    _fileLogger?.e(
      scrubbedMessage,
      error: scrubbedError,
      stackTrace: stackTrace,
    );
  }

  static void logErrorToCrashlytics({
    required String message,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    if (isTestMode) return;
    final scrubbedMessage = scrubPii(message);
    final scrubbedError = error == null ? null : scrubPii(error.toString());
    _consoleLogger.e(
      scrubbedMessage,
      error: scrubbedError,
      stackTrace: stackTrace,
    );
    _fileLogger?.e(
      scrubbedMessage,
      error: scrubbedError,
      stackTrace: stackTrace,
    );

    // Pass the original error so Crashlytics groups by exception type,
    // and use the scrubbed message as the searchable reason.
    if (!kDebugMode) {
      _crashlyticsService?.recordError(
        error ?? scrubbedMessage,
        stackTrace,
        reason: scrubbedMessage,
      );
    }
  }

  static void logWarning(String message, [StackTrace? stackTrace]) {
    if (isTestMode) return;
    _consoleLogger.w(scrubPii(message), stackTrace: stackTrace);
    _fileLogger?.w(scrubPii(message), stackTrace: stackTrace);
  }

  static void logDebug(String message, [StackTrace? stackTrace]) {
    if (isTestMode) return;
    _consoleLogger.d(scrubPii(message), stackTrace: stackTrace);
    _fileLogger?.d(scrubPii(message), stackTrace: stackTrace);
  }

  // PII scrubber. Catches recognizable shapes (emails, tokens, codes).
  // Does not catch user-generated content like habit names, that's on
  // the caller per the "do not interpolate user content" rule.

  static final RegExp _emailRegex = RegExp(r'[\w.+-]+@[\w-]+\.[\w.-]+');
  static final RegExp _bearerRegex = RegExp(
    r'Bearer\s+[A-Za-z0-9_\-.]+',
    caseSensitive: false,
  );
  static final RegExp _jwtRegex = RegExp(
    r'eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]*',
  );
  static final RegExp _firebaseKeyRegex = RegExp(
    r'AIza[0-9A-Za-z\-_]{35}',
  );
  static final RegExp _recoveryCodeRegex = RegExp(
    r'\b[A-Z0-9]{4}-[A-Z0-9]{4}-[A-Z0-9]{4}-[A-Z0-9]{4}\b',
  );
  static final RegExp _transferPinRegex = RegExp(
    r'\bpin[:=\s"]*\d{6}\b',
    caseSensitive: false,
  );

  // Order matters: specific patterns (JWT) run before general ones
  // (Bearer) so the right token gets the right replacement.
  @visibleForTesting
  static String scrubPii(String input) {
    return input
        .replaceAll(_jwtRegex, '[jwt]')
        .replaceAllMapped(_bearerRegex, (_) => 'Bearer [token]')
        .replaceAll(_firebaseKeyRegex, '[firebase_key]')
        .replaceAll(_recoveryCodeRegex, '[recovery_code]')
        .replaceAllMapped(_transferPinRegex, (_) => 'pin=[pin]')
        .replaceAll(_emailRegex, '[email]');
  }
}
