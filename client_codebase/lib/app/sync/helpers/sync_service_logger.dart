import 'package:scope/app/sync/adapters/sync_adapter.dart';
import 'package:scope/app/sync/formatted_sync_result.dart';
import 'package:scope/app/sync/helpers/local_repositories_factory.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/services/logger_service.dart';

class SyncServiceLogger {
  static void logItemsSent({
    required Map<String, List<Object>> dtoMap,
    required List<SyncAdapter> syncAdapters,
  }) {
    final counts = <String, int>{};
    var total = 0;

    for (final adapter in syncAdapters.where((a) => a.sendsToServer)) {
      final count = (dtoMap[adapter.dataSourceKey] ?? []).length;
      if (count > 0) {
        counts[adapter.dataSourceKey] = count;
      }
      total += count;
    }

    final details = counts.entries
        .map((e) => '${e.key}: ${e.value}')
        .join(', ');

    LoggerService.logDebug(
      'Sync sending $total items${details.isNotEmpty ? ' ($details)' : ''}',
    );
  }

  // Sample of pending IDs per table (truncated). Helps tell same-items-
  // re-sent (upload not clearing needsSync) from genuine churn.
  static void logPendingSampleIds({
    required Map<String, List<BaseModel>> pendingChanges,
  }) {
    final samples = <String>[];
    for (final entry in pendingChanges.entries) {
      if (entry.value.isEmpty) {
        continue;
      }
      final ids = entry.value.take(3).map((e) => _truncateId(e.id)).join(',');
      final suffix = entry.value.length > 3
          ? ',+${entry.value.length - 3}'
          : '';
      samples.add('${entry.key}=[$ids$suffix]');
    }
    if (samples.isEmpty) {
      return;
    }
    LoggerService.logDebug('Sync pending IDs: ${samples.join(' ')}');
  }

  static void logItemsReceived({
    required FormattedSyncResult result,
    required Map<String, List<Object>> sentDtoMap,
    required List<SyncAdapter> syncAdapters,
  }) {
    final counts = <String, int>{};
    var total = 0;

    for (final adapter in syncAdapters) {
      final count = result.syncedItems[adapter.dataSourceKey]?.length ?? 0;
      if (count > 0) {
        counts[adapter.dataSourceKey] = count;
      }
      total += count;
    }

    final details = counts.entries
        .map((e) => '${e.key}: ${e.value}')
        .join(', ');

    LoggerService.logDebug(
      'Sync received $total items${details.isNotEmpty ? ' ($details)' : ''}',
    );

    // Two-way entities the client uploaded but server did NOT echo back.
    // The server should always echo back uploaded items so the client can
    // clear `needsSync`; a missing echo means the item will be re-sent
    // forever on every sync cycle.
    final missingEchoes = <String>[];
    for (final adapter in syncAdapters.where((a) => a.sendsToServer)) {
      final sent = (sentDtoMap[adapter.dataSourceKey] ?? []).length;
      if (sent == 0) {
        continue;
      }
      final received = result.syncedItems[adapter.dataSourceKey]?.length ?? 0;
      if (received < sent) {
        missingEchoes.add('${adapter.dataSourceKey}: $received/$sent');
      }
    }
    if (missingEchoes.isNotEmpty) {
      LoggerService.logWarning(
        'Sync echo mismatch (received < sent) - items will re-send: '
        '${missingEchoes.join(', ')}',
      );
    }
  }

  // Counts rows still needsSync=true after a sync. Non-zero on an
  // upload-capable table = upload didn't clear the flag = same items
  // will re-send next cycle. Core diagnostic for "sent forever" bugs.
  static Future<void> logPostSyncResiduals({
    required LocalDataSourcesMap localDataSources,
    required List<SyncAdapter> syncAdapters,
  }) async {
    final residuals = <String, int>{};
    var total = 0;

    final uploadKeys = syncAdapters
        .where((a) => a.sendsToServer)
        .map((a) => a.dataSourceKey)
        .toSet();

    for (final entry in localDataSources.entries) {
      if (!uploadKeys.contains(entry.key)) {
        continue;
      }
      final count = await entry.value.countPendingChanges();
      if (count > 0) {
        residuals[entry.key] = count;
        total += count;
      }
    }

    if (residuals.isEmpty) {
      LoggerService.logDebug('Sync residuals: 0 items still pending');
      return;
    }

    final details = residuals.entries
        .map((e) => '${e.key}: ${e.value}')
        .join(', ');
    LoggerService.logWarning(
      'Sync residuals: $total items still need sync ($details) - '
      'upload likely not clearing needsSync flag',
    );
  }

  static String _truncateId(String id) {
    if (id.length <= 8) {
      return id;
    }
    return id.substring(0, 8);
  }
}
