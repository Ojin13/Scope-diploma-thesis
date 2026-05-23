import 'dart:convert';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/events/username_changed_event_payload.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/profile/domain/models/user_level.dart';
import 'package:scope/features/profile/domain/services/profile_facade.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/layers/domain/usecases/image_storage/dto/upload_profile_image_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/user_modification_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'profile_bloc.freezed.dart';
part 'profile_bloc_event.dart';
part 'profile_bloc_state.dart';

@injectable
class ProfileBloc extends Bloc<ProfileBlocEvent, ProfileBlocState> {
  ProfileBloc({
    required ProfileFacade profileFacade,
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
    required UserEventRepository userEventRepository,
  }) : _profileFacade = profileFacade,
       _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       _userEventRepository = userEventRepository,
       super(const ProfileBlocState()) {
    on<ProfileBlocEvent>(
      (event, emit) => event.map(
        uploadImage: (e) => _onUploadImage(e, emit),
        watchStats: (e) => _onWatchStats(e, emit),
        watchUserLevel: (e) => _onWatchUserLevel(e, emit),
        updateUsername: (_) =>
            Future<void>.value(), // Handled by dedicated debounced handler
      ),
    );
    on<_UpdateUsernameEvent>(
      _onUpdateUsername,
      transformer: (events, mapper) => events
          .debounceTime(const Duration(milliseconds: 800))
          .flatMap(mapper),
    );

    add(const ProfileBlocEvent.watchStats());
    add(const ProfileBlocEvent.watchUserLevel());
  }
  final ProfileFacade _profileFacade;
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;
  final UserEventRepository _userEventRepository;

  Future<void> _onUploadImage(
    _UploadImageEvent event,
    Emitter<ProfileBlocState> emit,
  ) async {
    emit(state.copyWith(isUploadingImage: true));

    try {
      final result = await _profileFacade.uploadProfileImageUseCase(
        UploadProfileImageDto(
          imageData: event.imageData,
          contentType: event.contentType,
        ),
      );

      switch (result) {
        case Failure(:final message):
          emit(state.copyWith(isUploadingImage: false));
          _snackBarService.showSnackBar(
            message: message,
            type: SnackBarType.error,
          );
        case Success(:final value):
          final newFilename = value;
          final updateResult = await _profileFacade.updateCurrentUserUsecase(
            UserModificationDto(profilePictureFilename: newFilename),
          );

          switch (updateResult) {
            case Success():
              break;
            case Failure():
              break;
          }

          emit(state.copyWith(isUploadingImage: false));
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to upload profile image';
      LoggerService.logError(msg, e, stackTrace);
      emit(state.copyWith(isUploadingImage: false));
      _snackBarService.showSnackBar(message: msg, type: SnackBarType.error);
    }
  }

  Future<void> _onWatchStats(
    _WatchStatsEvent event,
    Emitter<ProfileBlocState> emit,
  ) async {
    emit(state.copyWith(isLoadingRealLifeStats: true));

    try {
      final result = await _habitFacade.getRealLifeStatsUseCase(NoParams());

      switch (result) {
        case Success(:final value):
          final statsStream = value;
          await emit.forEach(
            statsStream,
            onData: (realLifeStats) {
              return state.copyWith(
                isLoadingRealLifeStats: false,
                realLifeStats: realLifeStats,
              );
            },
            onError: (error, stackTrace) {
              const msg = 'Failed to load stats';
              LoggerService.logError(msg, error, stackTrace);
              return state.copyWith(isLoadingRealLifeStats: false);
            },
          );
        case Failure():
          emit(state.copyWith(isLoadingRealLifeStats: false));
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to load stats';
      LoggerService.logError(msg, e, stackTrace);
      emit(state.copyWith(isLoadingRealLifeStats: false));
    }
  }

  Future<void> _onWatchUserLevel(
    _WatchUserLevelEvent event,
    Emitter<ProfileBlocState> emit,
  ) async {
    emit(state.copyWith(isLoadingUserLevel: true));

    try {
      final result = await _profileFacade.getUserLevelStreamUseCase(NoParams());

      switch (result) {
        case Success(:final value):
          await emit.forEach(
            value,
            onData: (userLevel) {
              return state.copyWith(
                isLoadingUserLevel: false,
                userLevel: userLevel,
              );
            },
            onError: (error, stackTrace) {
              return state.copyWith(isLoadingUserLevel: false);
            },
          );
        case Failure():
          emit(state.copyWith(isLoadingUserLevel: false));
      }
    } on Exception {
      emit(state.copyWith(isLoadingUserLevel: false));
    }
  }

  Future<void> _onUpdateUsername(
    _UpdateUsernameEvent event,
    Emitter<ProfileBlocState> emit,
  ) async {
    try {
      final result = await _profileFacade.updateCurrentUserUsecase(
        UserModificationDto(userName: event.username),
      );

      switch (result) {
        case Success():
          await _userEventRepository.create(
            UserEvent(
              id: createUuid(),
              eventType: UserEventType.usernameChanged,
              eventData: jsonEncode(
                UsernameChangedEventPayload(
                  username: event.username,
                ).toJson(),
              ),
              isDeleted: false,
            ),
          );

          _snackBarService.showSnackBar(
            message: 'Username updated successfully.',
            type: SnackBarType.success,
          );
        case Failure():
          _snackBarService.showSnackBar(
            message: 'Failed to update username. Please try again.',
            type: SnackBarType.error,
            tryAgainCallback: () {
              if (isClosed) return;
              add(ProfileBlocEvent.updateUsername(username: event.username));
            },
          );
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update username';
      LoggerService.logError(msg, e, stackTrace);
      _snackBarService.showSnackBar(
        message: 'Failed to update username. Please try again.',
        type: SnackBarType.error,
      );
    }
  }
}
