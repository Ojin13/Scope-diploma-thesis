import 'package:scope/app/sync/adapters/sync_adapter.dart';
import 'package:scope/app/sync/formatted_sync_result.dart';
import 'package:scope/app/sync/helpers/sync_changes_request_dto_builder.dart';
import 'package:scope_core/layers/data/remote/dto/sync/request/sync_changes_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/sync/response/sync_response_dto.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/services/encryption_service.dart';

class SyncServiceFormatter {
  SyncServiceFormatter({
    required this.syncAdapters,
    required this.encryptionService,
  });

  final List<SyncAdapter> syncAdapters;
  final EncryptionService encryptionService;

  // Returns a map of dataSourceKey to DTO list.
  Future<Map<String, List<Object>>> buildSyncDtos(
    Map<String, List<BaseModel>> pendingChanges,
  ) async {
    final dtosMap = <String, List<Object>>{};
    for (final adapter in syncAdapters.where((a) => a.sendsToServer)) {
      final entities = pendingChanges[adapter.dataSourceKey] ?? [];
      final filtered = adapter.filterEntities(entities);
      dtosMap[adapter.dataSourceKey] = await adapter.toDtos(
        filtered,
        encryptionService.encrypt,
      );
    }
    return dtosMap;
  }

  // Each adapter populates its own builder field - generic, no
  // entity-specific code here.
  SyncChangesRequestDto assembleRequestDto(
    Map<String, List<Object>> dtosMap,
    DateTime lastSyncTime, {
    DateTime? clientResetAtUtc,
  }) {
    final builder = SyncChangesRequestDtoBuilder();
    for (final adapter in syncAdapters.where((a) => a.sendsToServer)) {
      adapter.contributeToRequestDto(
        builder,
        dtosMap[adapter.dataSourceKey] ?? [],
      );
    }
    return builder.build(lastSyncTime, clientResetAtUtc: clientResetAtUtc);
  }

  // Each adapter extracts its own DTOs - generic, no entity-specific code.
  Future<FormattedSyncResult> formatSyncResult(
    SyncResponseDto syncResponse,
  ) async {
    final syncedItems = <String, List<BaseModel>>{};

    for (final adapter in syncAdapters) {
      final dtos = adapter.extractFromResponse(syncResponse);
      if (dtos.isNotEmpty) {
        syncedItems[adapter.dataSourceKey] = await adapter.fromDtos(
          dtos,
          encryptionService.decrypt,
        );
      }
    }

    return FormattedSyncResult(
      syncedItems: syncedItems,
      // Sync envelope timestamps stay UTC-tagged - see skill `datetime-sync`.
      syncPerformedAt: syncResponse.syncPerformedAtUtc.toUtc(),
      serverResetAtUtc: syncResponse.serverResetAtUtc?.toUtc(),
    );
  }
}
