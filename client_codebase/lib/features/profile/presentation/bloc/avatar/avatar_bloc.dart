import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_data.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_key.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/get_current_user_data_usecase.dart';
import 'package:scope_core/utils/result.dart';

part 'avatar_bloc_event.dart';
part 'avatar_bloc_state.dart';
part 'avatar_bloc.freezed.dart';

@injectable
class AvatarBloc extends Bloc<AvatarBlocEvent, AvatarBlocState> {
  AvatarBloc({
    required ImageCacheRepository imageCacheRepository,
    required AuthRepository authRepository,
    required GetCurrentUserDataUseCase getCurrentUserDataUseCase,
    required UserRepository userRepository,
  }) : _imageCacheRepository = imageCacheRepository,
       _authRepository = authRepository,
       _getCurrentUserDataUseCase = getCurrentUserDataUseCase,
       _userRepository = userRepository,
       super(const AvatarBlocState()) {
    on<AvatarBlocEvent>(
      (event, emit) => event.map(watchAvatar: (e) => _onWatchAvatar(e, emit)),
    );
  }
  final ImageCacheRepository _imageCacheRepository;
  final AuthRepository _authRepository;
  final GetCurrentUserDataUseCase _getCurrentUserDataUseCase;
  final UserRepository _userRepository;

  Future<void> _onWatchAvatar(
    _WatchAvatarEvent event,
    Emitter<AvatarBlocState> emit,
  ) async {
    emit(state.copyWith(status: AvatarStatus.loading));

    final currentUserIdResult = _authRepository.getCurrentUserId();

    switch (currentUserIdResult) {
      case Success(:final value):
        final currentUserId = value;

        if (currentUserId == event.userId) {
          await _watchCurrentUserAvatar(event.userId, emit);
        } else {
          await _loadOtherUserAvatar(event.userId, emit);
        }

      case Failure():
        emit(state.copyWith(status: AvatarStatus.error));
    }
  }

  Future<void> _watchCurrentUserAvatar(
    String userId,
    Emitter<AvatarBlocState> emit,
  ) async {
    final userStreamResult = await _getCurrentUserDataUseCase(NoParams());

    switch (userStreamResult) {
      case Success(:final value):
        final userStream = value;

        await emit.onEach<AppUser?>(
          userStream,
          onData: (user) async {
            if (user == null || user.profilePictureFilename == null) {
              emit(state.copyWith(status: AvatarStatus.initial, data: null));
              return;
            }

            final result = await _imageCacheRepository.getImage(
              ImageKey.profile(userId, user.profilePictureFilename!),
            );

            switch (result) {
              case Success(:final value):
                emit(state.copyWith(status: AvatarStatus.loaded, data: value));
              case Failure():
                emit(state.copyWith(status: AvatarStatus.error, data: null));
            }
          },
        );

      case Failure():
        emit(state.copyWith(status: AvatarStatus.error));
    }
  }

  Future<void> _loadOtherUserAvatar(
    String userId,
    Emitter<AvatarBlocState> emit,
  ) async {
    // kick off a fetch and rely on the cache stream for the result
    unawaited(_userRepository.fetchUserById(userId));

    await emit.onEach<Map<String, AppUser>>(
      _userRepository.userCache,
      onData: (userMap) async {
        final user = userMap[userId];

        if (user == null || user.profilePictureFilename == null) {
          emit(state.copyWith(status: AvatarStatus.initial, data: null));
          return;
        }

        final imageResult = await _imageCacheRepository.getImage(
          ImageKey.profile(userId, user.profilePictureFilename!),
        );

        switch (imageResult) {
          case Success(:final value):
            emit(state.copyWith(status: AvatarStatus.loaded, data: value));
          case Failure():
            emit(state.copyWith(status: AvatarStatus.error, data: null));
        }
      },
    );
  }
}
