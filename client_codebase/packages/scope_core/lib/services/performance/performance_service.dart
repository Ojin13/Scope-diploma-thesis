import 'package:injectable/injectable.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/performance/performance_provider.dart';

// Wraps PerformanceProvider with error handling so tracking never
// crashes user operations. All exceptions are caught and logged.
@LazySingleton()
class PerformanceService {
  PerformanceService(this._provider);

  final PerformanceProvider _provider;

  // Returns null if the trace fails to start. Safe to pass to the other
  // methods here, they all no-op on null.
  Future<String?> startTrace(String name) async {
    try {
      return await _provider.startTrace(name);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'PerformanceService: Failed to start trace "$name"',
        e,
        stackTrace,
      );
      return null;
    }
  }

  Future<void> stopTrace(String? traceId) async {
    if (traceId == null) {
      return;
    }

    try {
      await _provider.stopTrace(traceId);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'PerformanceService: Failed to stop trace',
        e,
        stackTrace,
      );
    }
  }

  Future<void> putMetric(String? traceId, String metricName, int value) async {
    if (traceId == null) {
      return;
    }

    try {
      await _provider.putMetric(traceId, metricName, value);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'PerformanceService: Failed to put metric "$metricName"',
        e,
        stackTrace,
      );
    }
  }

  Future<void> incrementMetric(
    String? traceId,
    String metricName, {
    int by = 1,
  }) async {
    if (traceId == null) {
      return;
    }

    try {
      await _provider.incrementMetric(traceId, metricName, by);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'PerformanceService: Failed to increment metric "$metricName"',
        e,
        stackTrace,
      );
    }
  }

  Future<void> putAttribute(
    String? traceId,
    String attributeName,
    String value,
  ) async {
    if (traceId == null) {
      return;
    }

    try {
      await _provider.putAttribute(traceId, attributeName, value);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'PerformanceService: Failed to put attribute "$attributeName"',
        e,
        stackTrace,
      );
    }
  }

  Future<void> setCollectionEnabled({required bool enabled}) async {
    try {
      await _provider.setPerformanceCollectionEnabled(enabled: enabled);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'PerformanceService: Failed to set collection enabled',
        e,
        stackTrace,
      );
    }
  }
}
