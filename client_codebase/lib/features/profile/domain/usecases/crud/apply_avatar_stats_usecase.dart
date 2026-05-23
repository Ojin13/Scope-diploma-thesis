import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/habits/domain/models/events/identity_attributes_updated_event_payload.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/profile/domain/usecases/dto/avatar_stats_allocation_dto.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class ApplyAvatarStatsUseCase
    implements UseCase<void, AvatarStatsAllocationDto> {
  ApplyAvatarStatsUseCase(
    this._userRepository,
    this._analyticsService,
    this._userEventRepository,
    this._completeChecklistItemUseCase,
  );

  final UserRepository _userRepository;
  final AnalyticsService _analyticsService;
  final UserEventRepository _userEventRepository;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;

  @override
  Future<Result<void>> call(AvatarStatsAllocationDto dto) async {
    LoggerService.logDebug(
      'ApplyAvatarStatsUseCase: applying avatar stats '
      'armor=${dto.armor} strength=${dto.strength} '
      'intelligence=${dto.intelligence} speed=${dto.speed} '
      'luck=${dto.luck} vitality=${dto.vitality}',
    );
    try {
      final currentUserResult = await _userRepository.getCurrentUser();
      switch (currentUserResult) {
        case Success(:final value):
          if (value == null) {
            return const Failure('No current user found');
          }

          final currentUser = value;
          final targetStats = IdentityAttributesContainer(
            armor: dto.armor,
            strength: dto.strength,
            intelligence: dto.intelligence,
            speed: dto.speed,
            luck: dto.luck,
            vitality: dto.vitality,
          );
          final currentStats = AvatarStatsService.toGameStats(currentUser);
          final level = AvatarStatsService.calculateLevel(currentUser);
          final baseline = AvatarStatsService.getInitialStats(
            currentUser.avatarClass!,
          );
          final validationResult =
              IdentityAttributesAllocationService.validateAllocation(
                target: targetStats,
                baseline: baseline,
                level: level,
                rules: AvatarStatsService.allocationRules,
              );

          switch (validationResult) {
            case Success():
              break;
            case Failure(:final message):
              LoggerService.logWarning(message);
              return Failure(message);
          }

          final updatedUser = currentUser.copyWith(
            armor: dto.armor,
            strength: dto.strength,
            intelligence: dto.intelligence,
            speed: dto.speed,
            luck: dto.luck,
            vitality: dto.vitality,
          );

          final updateResult = await _userRepository.update(updatedUser);
          switch (updateResult) {
            case Success():
              final pointsSpentBefore =
                  IdentityAttributesAllocationService.calculateSpentSkillPoints(
                    current: currentStats,
                    baseline: baseline,
                  );
              final pointsSpentAfter =
                  IdentityAttributesAllocationService.calculateSpentSkillPoints(
                    current: targetStats,
                    baseline: baseline,
                  );
              final pointsSpent = pointsSpentAfter - pointsSpentBefore;

              if (pointsSpent > 0) {
                unawaited(
                  _analyticsService.logEvent(
                    AnalyticsEvent.avatarStatsAllocated(
                      pointsSpent: pointsSpent,
                    ),
                  ),
                );
              }

              if (pointsSpentAfter > 0) {
                unawaited(
                  _completeChecklistItemUseCase(
                    ChecklistItemType.allocateSoldierSkillPoints,
                  ),
                );
              }

              await _userEventRepository.create(
                UserEvent(
                  id: createUuid(),
                  eventType: UserEventType.identityAttributesUpdated,
                  eventData: jsonEncode(
                    IdentityAttributesUpdatedEventPayload(
                      armor: dto.armor,
                      strength: dto.strength,
                      intelligence: dto.intelligence,
                      speed: dto.speed,
                      luck: dto.luck,
                      vitality: dto.vitality,
                    ).toJson(),
                  ),
                  isDeleted: false,
                ),
              );

              return const Success(null);
            case Failure(:final message):
              LoggerService.logError('Failed to apply avatar stats', message);
              return Failure(message);
          }
        case Failure(:final message):
          LoggerService.logError('Failed to load current user', message);
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to apply avatar stats';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
