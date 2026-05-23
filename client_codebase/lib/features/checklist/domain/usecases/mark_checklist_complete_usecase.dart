import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// flips the user-level done flag, fires user event and analytics
@injectable
class MarkChecklistCompleteUseCase implements UseCase<void, NoParams> {
  MarkChecklistCompleteUseCase(
    this._userRepository,
    this._userEventRepository,
    this._analyticsService,
  );

  final UserRepository _userRepository;
  final UserEventRepository _userEventRepository;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<void>> call(NoParams _) async {
    LoggerService.logDebug(
      'MarkChecklistCompleteUseCase: marking checklist complete',
    );
    try {
      final result = await _userRepository.setChecklistCompleted();

      switch (result) {
        case Success(:final value):
          await _userEventRepository.create(
            UserEvent(
              id: createUuid(),
              eventType: UserEventType.checklistCompleted,
              eventData: '{}',
              isDeleted: false,
            ),
          );

          final durationHours = MockableDate.localNow()
              .difference(value.createdAt)
              .inHours;

          unawaited(
            _analyticsService.logEvent(
              AnalyticsEvent.checklistCompleted(durationHours: durationHours),
            ),
          );

          unawaited(
            _analyticsService.setUserProperty(
              name: AnalyticsConstants.userPropChecklistCompleted,
              value: 'true',
            ),
          );

          return const Success(null);
        case Failure(:final message):
          LoggerService.logWarning('Failed to set checklist completed');
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to mark checklist as completed';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
