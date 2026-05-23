import 'package:scope_core/services/performance/performance_constants.dart';
import 'package:scope_core/services/performance/performance_service.dart';

class SyncServiceTraces {
  SyncServiceTraces(this.performanceService);
  final PerformanceService performanceService;

  Future<String?> startSyncTrace() async {
    return performanceService.startTrace(
      PerformanceConstants.syncFullOperation,
    );
  }

  Future<String?> startPhaseTrace(String phaseName) async {
    return performanceService.startTrace(phaseName);
  }

  Future<void> stopPhaseTrace(String? traceId) async {
    await performanceService.stopTrace(traceId);
  }

  Future<void> markSyncSuccess(String? syncTraceId) async {
    await performanceService.putAttribute(
      syncTraceId,
      PerformanceConstants.attrSyncStatus,
      PerformanceSyncStatus.success.value,
    );
    await performanceService.stopTrace(syncTraceId);
  }

  Future<void> markSyncFailure(
    String? syncTraceId,
    PerformanceSyncErrorType errorType,
  ) async {
    await performanceService.putAttribute(
      syncTraceId,
      PerformanceConstants.attrSyncStatus,
      PerformanceSyncStatus.failure.value,
    );
    await performanceService.putAttribute(
      syncTraceId,
      PerformanceConstants.attrErrorType,
      errorType.value,
    );
    await performanceService.stopTrace(syncTraceId);
  }
}
