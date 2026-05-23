import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class SelectAvatarClassUseCase implements UseCase<void, AvatarClass> {
  SelectAvatarClassUseCase(
    this._userRepository,
    this._analyticsService,
    this._remoteDbDataSource,
  );

  final UserRepository _userRepository;
  final AnalyticsService _analyticsService;
  final RemoteDbDataSource _remoteDbDataSource;

  @override
  Future<Result<void>> call(AvatarClass avatarClass) async {
    LoggerService.logDebug(
      'SelectAvatarClassUseCase: selecting class=${avatarClass.name}',
    );
    try {
      final currentUserResult = await _userRepository.getCurrentUser();
      switch (currentUserResult) {
        case Success(:final value):
          if (value == null) {
            return const Failure('No current user found');
          }

          final initialStats = AvatarStatsService.getInitialStats(avatarClass);

          if (!value.isAnonymous) {
            final remoteResult = await _remoteDbDataSource.selectAvatarClass(
              avatarClass: avatarClass,
              initialStats: initialStats,
            );

            switch (remoteResult) {
              case Failure(:final message, :final errorCode):
                LoggerService.logError(
                  'Failed to select avatar class on backend',
                  message,
                );
                return Failure(message, errorCode: errorCode);
              case Success():
                break;
            }
          }

          final updatedUser = value.copyWith(
            avatarClass: avatarClass,
            armor: initialStats.armor,
            strength: initialStats.strength,
            intelligence: initialStats.intelligence,
            speed: initialStats.speed,
            luck: initialStats.luck,
            vitality: initialStats.vitality,
          );

          final updateResult = await _userRepository.update(updatedUser);
          switch (updateResult) {
            case Success():
              unawaited(
                _analyticsService.logEvent(
                  AnalyticsEvent.avatarClassSelected(
                    avatarClass: avatarClass.name,
                  ),
                ),
              );
              unawaited(
                _analyticsService.setUserProperty(
                  name: AnalyticsConstants.userPropAvatarClass,
                  value: avatarClass.name,
                ),
              );
              return const Success(null);
            case Failure(:final message):
              LoggerService.logError(
                'Failed to save avatar class selection locally',
                message,
              );
              return Failure(message);
          }

        case Failure(:final message):
          LoggerService.logError('Failed to load current user', message);
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to select avatar class';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
