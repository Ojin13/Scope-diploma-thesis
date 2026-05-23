import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/user_modification_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UpdateCurrentUserUsecase implements UseCase<void, UserModificationDto> {
  UpdateCurrentUserUsecase(this.userRepository);
  final UserRepository userRepository;

  @override
  Future<Result<void>> call(UserModificationDto dto) async {
    LoggerService.logDebug(
      'UpdateCurrentUserUsecase: updating current user '
      'userNameChanged=${dto.userName != null} '
      'profilePictureChanged=${dto.profilePictureFilename != null}',
    );
    try {
      final currentUserResult = await userRepository.getCurrentUser();

      switch (currentUserResult) {
        case Success(:final value):
          {
            if (value == null) {
              const msg = 'No current user found';
              LoggerService.logError(msg, 'User is null');
              return const Failure(msg);
            }

            // Only touch fields that the DTO actually provides.
            final updatedUser = value.copyWith(
              userName: dto.userName ?? value.userName,
              profilePictureFilename:
                  dto.profilePictureFilename ?? value.profilePictureFilename,
            );

            final result = await userRepository.update(updatedUser);

            switch (result) {
              case Failure(:final message):
                LoggerService.logError(
                  'Failed to update current user',
                  message,
                );
                return Failure(message);
              case Success():
                return const Success(null);
            }
          }
        case Failure(:final message):
          LoggerService.logError('Failed to get current user', message);
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update current user';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
