import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/checklist/domain/repository/checklist_item_repository.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class SeedChecklistItemsUseCase implements UseCase<void, NoParams> {
  SeedChecklistItemsUseCase(
    this._checklistItemRepository,
    this._authRepository,
    this._analyticsService,
  );

  final ChecklistItemRepository _checklistItemRepository;
  final AuthRepository _authRepository;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<void>> call(NoParams _) async {
    LoggerService.logDebug(
      'SeedChecklistItemsUseCase: seeding checklist items',
    );
    try {
      // skip if not signed in yet, seeding retries after auth
      final userIdResult = _authRepository.getCurrentUserId();
      final userId = switch (userIdResult) {
        Success(:final value) => value,
        Failure() => null,
      };

      if (userId == null) {
        return const Success(null);
      }

      final existingResult = await _checklistItemRepository.getSnapshot();
      final existingIds = <String>{};

      if (existingResult is Success<List<ChecklistItem>>) {
        for (final item in existingResult.value) {
          existingIds.add(item.id);
        }
      }

      // funnel-start only on the very first seed for this user
      final isFirstSeed = existingIds.isEmpty;

      for (final type in ChecklistItemType.values) {
        final deterministicId = '${userId}_checklist_${type.name}';

        if (existingIds.contains(deterministicId)) {
          continue;
        }

        final item = ChecklistItem(
          id: deterministicId,
          itemType: type,
          isCompleted: false,
          isDeleted: false,
        );

        final result = await _checklistItemRepository.seed(item);
        if (result is Failure) {
          LoggerService.logWarning(
            'Failed to seed checklist item: ${type.name}',
          );
          return Failure('Failed to seed checklist item: ${type.name}');
        }
      }

      if (isFirstSeed) {
        unawaited(
          _analyticsService.logEvent(const AnalyticsEvent.checklistStarted()),
        );
      }

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to seed checklist items';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
