import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/stat_allocation_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class ApplyStatsUseCase implements UseCase<Soldier, ApplyStatsDto> {
  ApplyStatsUseCase(
    this._soldierRepository,
    this._analyticsService,
    this._completeChecklistItemUseCase,
  );
  final SoldierRepository _soldierRepository;
  final AnalyticsService _analyticsService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;

  @override
  Future<Result<Soldier>> call(ApplyStatsDto dto) async {
    LoggerService.logDebug(
      'ApplyStatsUseCase: applying stats soldierId=${dto.soldierId} '
      'class=${dto.soldierClass.name} level=${dto.level} '
      'armor=${dto.armor} strength=${dto.strength} '
      'intelligence=${dto.intelligence} speed=${dto.speed} '
      'luck=${dto.luck} vitality=${dto.vitality}',
    );
    try {
      final existingResult = await _soldierRepository.getById(dto.soldierId);

      switch (existingResult) {
        case Success(value: final existingSoldier):
          // use class from dto, the stored soldier may be stale on class switch
          final initial = SoldierStatsService.getInitialStats(dto.soldierClass);
          final targetStats = IdentityAttributesContainer(
            armor: dto.armor,
            strength: dto.strength,
            intelligence: dto.intelligence,
            speed: dto.speed,
            luck: dto.luck,
            vitality: dto.vitality,
          );
          final baselineStats = IdentityAttributesContainer(
            armor: initial.armor,
            strength: initial.strength,
            intelligence: initial.intelligence,
            speed: initial.speed,
            luck: initial.luck,
            vitality: initial.vitality,
          );
          final validationResult =
              IdentityAttributesAllocationService.validateAllocation(
                target: targetStats,
                baseline: baselineStats,
                level: dto.level,
                rules: const GameStatsAllocationRules(
                  maxStatValue: SoldierStatsService.maxStatValue,
                  pointsPerLevel: SoldierStatsService.skillPointsPerLevel,
                ),
              );

          switch (validationResult) {
            case Success():
              break;
            case Failure(:final message):
              LoggerService.logWarning(message);
              return Failure(message);
          }

          final updatedSoldier = existingSoldier.copyWith(
            armor: dto.armor,
            strength: dto.strength,
            intelligence: dto.intelligence,
            speed: dto.speed,
            luck: dto.luck,
            vitality: dto.vitality,
          );

          final result = await _soldierRepository.update(updatedSoldier);

          switch (result) {
            case Success(:final value):
              LoggerService.logDebug('Applied stats to soldier id=${value.id}');

              final totalSpent =
                  IdentityAttributesAllocationService.calculateSpentSkillPoints(
                    current: targetStats,
                    baseline: baselineStats,
                  );
              if (totalSpent > 0) {
                unawaited(
                  _analyticsService.logEvent(
                    AnalyticsEvent.soldierStatsAllocated(
                      pointsSpent: totalSpent,
                    ),
                  ),
                );

                unawaited(
                  _completeChecklistItemUseCase(
                    ChecklistItemType.allocateSoldierSkillPoints,
                  ),
                );
              }

              return Success(value);
            case Failure(:final message):
              LoggerService.logError('Failed to apply stats', message);
              return Failure(message);
          }

        case Failure(:final message):
          LoggerService.logError(
            'Failed to get soldier for stat application',
            message,
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to apply stats to soldier';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
