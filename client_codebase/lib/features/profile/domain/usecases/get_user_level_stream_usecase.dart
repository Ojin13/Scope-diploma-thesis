import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/services/experience_service.dart';
import 'package:scope/features/profile/domain/models/user_level.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetUserLevelStreamUseCase
    implements UseCase<Stream<UserLevel>, NoParams> {
  GetUserLevelStreamUseCase(this._userRepository, this._authRepository);
  final UserRepository _userRepository;
  final AuthRepository _authRepository;

  @override
  Future<Result<Stream<UserLevel>>> call(NoParams params) async {
    try {
      final userId = _authRepository.getCurrentUserIdOrThrow();
      final streamResult = _userRepository.getStreamById(userId);

      switch (streamResult) {
        case Failure(:final message):
          return Failure('Failed to get user stream: $message');
        case Success(:final value):
          final userLevelStream = value.map((user) {
            final totalExp = user?.expAmount ?? 0;
            final level = ExperienceService.calculateLevelFromExperience(
              totalExp,
            );
            final currentLevelExp = ExperienceService.calculateExpForLevel(
              level,
            );
            final nextLevelExp = ExperienceService.calculateExpForLevel(
              level + 1,
            );

            return UserLevel(
              level: level,
              totalExp: totalExp,
              currentLevelExp: currentLevelExp,
              nextLevelExp: nextLevelExp,
            );
          });
          return Success(userLevelStream);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create user level stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
