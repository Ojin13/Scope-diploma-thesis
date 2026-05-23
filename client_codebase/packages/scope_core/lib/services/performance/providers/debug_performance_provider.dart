import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/performance/performance_provider.dart';

// Logs to the console for local dev. Does not send anything to a backend.
class DebugPerformanceProvider implements PerformanceProvider {
  DebugPerformanceProvider({this.allowLogging = true});

  final _traces = <String, _DebugTrace>{};
  final bool allowLogging;

  @override
  Future<String> startTrace(String name) async {
    final traceId = '${name}_${DateTime.now().millisecondsSinceEpoch}';
    _traces[traceId] = _DebugTrace(name: name, startTime: DateTime.now());

    if (allowLogging) {
      LoggerService.logDebug(
        'Performance [DEBUG]: Started trace "$name" [$traceId]',
      );
    }
    return traceId;
  }

  @override
  Future<void> stopTrace(String traceId) async {
    final trace = _traces.remove(traceId);
    if (trace != null) {
      final duration = DateTime.now().difference(trace.startTime);

      if (allowLogging) {
        LoggerService.logDebug(
          'Performance [DEBUG]: Stopped trace "${trace.name}" - Duration: ${duration.inMilliseconds}ms'
          '\n  Metrics: ${trace.metrics}'
          '\n  Attributes: ${trace.attributes}',
        );
      }
    }
  }

  @override
  Future<void> putMetric(String traceId, String metricName, int value) async {
    final trace = _traces[traceId];
    if (trace != null) {
      trace.metrics[metricName] = value;

      if (allowLogging) {
        LoggerService.logDebug(
          'Performance [DEBUG]: Metric "$metricName" = $value on trace "${trace.name}"',
        );
      }
    }
  }

  @override
  Future<void> incrementMetric(
    String traceId,
    String metricName,
    int incrementBy,
  ) async {
    final trace = _traces[traceId];
    if (trace != null) {
      trace.metrics[metricName] =
          (trace.metrics[metricName] ?? 0) + incrementBy;

      if (allowLogging) {
        LoggerService.logDebug(
          'Performance [DEBUG]: Incremented "$metricName" by $incrementBy on trace "${trace.name}"',
        );
      }
    }
  }

  @override
  Future<void> putAttribute(
    String traceId,
    String attributeName,
    String value,
  ) async {
    final trace = _traces[traceId];
    if (trace != null) {
      trace.attributes[attributeName] = value;

      if (allowLogging) {
        LoggerService.logDebug(
          'Performance [DEBUG]: Attribute "$attributeName" = "$value" on trace "${trace.name}"',
        );
      }
    }
  }

  @override
  Future<void> setPerformanceCollectionEnabled({required bool enabled}) async {
    if (allowLogging) {
      LoggerService.logDebug(
        'Performance [DEBUG]: setPerformanceCollectionEnabled($enabled)',
      );
    }
  }
}

class _DebugTrace {
  _DebugTrace({required this.name, required this.startTime});

  final String name;
  final DateTime startTime;
  final Map<String, int> metrics = {};
  final Map<String, String> attributes = {};
}
