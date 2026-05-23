import 'dart:async';

import 'package:collection/collection.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetCurrentUserDataUseCase implements UseCase<Stream<AppUser?>, NoParams> {
  GetCurrentUserDataUseCase(this.userRepository, this.authRepository);
  UserRepository userRepository;
  AuthRepository authRepository;

  @override
  Future<Result<Stream<AppUser?>>> call(_) async {
    try {
      final authStream = authRepository.authStateChanges;
      final allUsersStream = userRepository.getStream().getOrDefault(
        Stream.value(<AppUser>[]),
      );

      final combinedStream =
          CombineLatestStream.combine2<String?, List<AppUser>, AppUser?>(
            authStream,
            allUsersStream,
            (String? currentUserId, List<AppUser> allUsers) {
              if (currentUserId == null) {
                return null;
              }

              return allUsers.firstWhereOrNull(
                (user) => user.id == currentUserId,
              );
            },
          );

      return Success(combinedStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create current user data stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
