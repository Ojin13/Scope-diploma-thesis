import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetChecklistCompletedUseCase implements UseCase<bool, NoParams> {
  GetChecklistCompletedUseCase(this._userRepository);

  final UserRepository _userRepository;

  @override
  Future<Result<bool>> call(NoParams _) async {
    try {
      final result = await _userRepository.getCurrentUser();

      switch (result) {
        case Success(:final value):
          return Success(value?.hasCompletedChecklist ?? false);
        case Failure(:final message):
          LoggerService.logWarning(
            'Failed to get checklist completed status from user',
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get checklist completed status';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
