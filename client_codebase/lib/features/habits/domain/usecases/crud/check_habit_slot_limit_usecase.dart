import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/experience_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class CheckHabitSlotLimitUseCase implements UseCase<bool, NoParams> {
  CheckHabitSlotLimitUseCase(
    this._habitRepository,
    this._userRepository,
    this._authRepository,
  );

  final HabitRepository _habitRepository;
  final UserRepository _userRepository;
  final AuthRepository _authRepository;

  @override
  Future<Result<bool>> call(NoParams params) async {
    try {
      final userId = _authRepository.getCurrentUserIdOrThrow();
      final userResult = await _userRepository.getById(userId);

      switch (userResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to fetch user for habit slot check',
            message,
            StackTrace.current,
          );
          return const Failure('Failed to check habit slot limit');
        case Success(:final value):
          final level = ExperienceService.calculateLevelFromExperience(
            value.expAmount,
          );
          final limit = ExperienceService.getHabitSlotLimit(level);

          if (limit == null) {
            return const Success(true);
          }

          final habitsResult = await _habitRepository.getSnapshot();

          switch (habitsResult) {
            case Failure(:final message):
              LoggerService.logError(
                'Failed to fetch habits for slot limit check',
                message,
                StackTrace.current,
              );
              return const Failure('Failed to check habit slot limit');
            case Success(:final value):
              return Success(value.length < limit);
          }
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to check habit slot limit', e, stackTrace);
      return const Failure('Failed to check habit slot limit');
    }
  }
}
