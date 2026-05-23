import 'package:firebase_performance/firebase_performance.dart';
import 'package:scope_core/services/performance/performance_provider.dart';

class FirebasePerformanceProvider implements PerformanceProvider {
  final _traces = <String, Trace>{};
  final FirebasePerformance _performance = FirebasePerformance.instance;

  @override
  Future<String> startTrace(String name) async {
    final trace = _performance.newTrace(name);
    await trace.start();

    final traceId = '${name}_${DateTime.now().millisecondsSinceEpoch}';
    _traces[traceId] = trace;

    return traceId;
  }

  @override
  Future<void> stopTrace(String traceId) async {
    final trace = _traces.remove(traceId);
    if (trace != null) {
      await trace.stop();
    }
  }

  @override
  Future<void> putMetric(String traceId, String metricName, int value) async {
    final trace = _traces[traceId];
    if (trace != null) {
      trace.setMetric(metricName, value);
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
      trace.incrementMetric(metricName, incrementBy);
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
      trace.putAttribute(attributeName, value);
    }
  }

  @override
  Future<void> setPerformanceCollectionEnabled({required bool enabled}) async {
    await _performance.setPerformanceCollectionEnabled(enabled);
  }
}
