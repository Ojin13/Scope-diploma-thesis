import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/profile/domain/services/profile_facade.dart';
import 'package:scope/features/profile/domain/usecases/dto/avatar_stats_allocation_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'avatar_detail_bloc_event.dart';
part 'avatar_detail_bloc_state.dart';
part 'avatar_detail_bloc.freezed.dart';

@injectable
class AvatarDetailBloc
    extends Bloc<AvatarDetailBlocEvent, AvatarDetailBlocState> {
  AvatarDetailBloc({
    required ProfileFacade profileFacade,
    required SnackBarService snackBarService,
  }) : _profileFacade = profileFacade,
       _snackBarService = snackBarService,
       super(const AvatarDetailBlocState()) {
    on<AvatarDetailBlocEvent>(_onEvent);
  }

  final ProfileFacade _profileFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    AvatarDetailBlocEvent event,
    Emitter<AvatarDetailBlocState> emit,
  ) async {
    await event.map(
      watchAvatar: (e) => _onWatchAvatar(e, emit),
      modifyStat: (e) => _onModifyStat(e, emit),
      applyStats: (e) => _onApplyStats(e, emit),
    );
  }

  Future<void> _onWatchAvatar(
    _WatchAvatarEvent event,
    Emitter<AvatarDetailBlocState> emit,
  ) async {
    emit(state.copyWith(blocStatus: AvatarDetailBlocStatus.loading));
    final streamResult = await _profileFacade.getCurrentUserDataUseCase(
      NoParams(),
    );
    switch (streamResult) {
      case Success(:final value):
        await emit.forEach<AppUser?>(
          value,
          onData: (user) {
            if (user == null) {
              return state.copyWith(blocStatus: AvatarDetailBlocStatus.error);
            }

            return state.copyWith(
              blocStatus: AvatarDetailBlocStatus.loaded,
              user: user,
              level: AvatarStatsService.calculateLevel(user),
            );
          },
          onError: (error, stackTrace) {
            LoggerService.logError(
              'Failed to watch avatar stats',
              error,
              stackTrace,
            );
            _snackBarService.showSnackBar(
              message: 'Failed to load avatar stats.',
              type: SnackBarType.error,
            );
            return state.copyWith(blocStatus: AvatarDetailBlocStatus.error);
          },
        );
      case Failure():
        emit(state.copyWith(blocStatus: AvatarDetailBlocStatus.error));
    }
  }

  Future<void> _onModifyStat(
    _ModifyStatEvent event,
    Emitter<AvatarDetailBlocState> emit,
  ) async {
    if (state.user == null) {
      return;
    }

    final delta = event.delta;
    if (delta > 0) {
      final pendingTotal =
          state.pendingArmor +
          state.pendingStrength +
          state.pendingIntelligence +
          state.pendingSpeed +
          state.pendingLuck +
          state.pendingVitality;
      final available = AvatarStatsService.calculateAvailableSkillPoints(
        user: state.user!,
        pendingTotal: pendingTotal,
      );
      if (available <= 0) {
        return;
      }

      final dbValue = _getCurrentDbStatValue(event.statType);
      final pendingValue = _getCurrentPendingValue(event.statType);
      if (dbValue + pendingValue + delta > AvatarStatsService.maxStatValue) {
        return;
      }
    }

    final currentPending = _getCurrentPendingValue(event.statType);
    if (delta < 0 && currentPending <= 0) {
      return;
    }

    final newPending = currentPending + delta;
    switch (event.statType) {
      case IdentityAttributes.armor:
        emit(state.copyWith(pendingArmor: newPending));
      case IdentityAttributes.strength:
        emit(state.copyWith(pendingStrength: newPending));
      case IdentityAttributes.intelligence:
        emit(state.copyWith(pendingIntelligence: newPending));
      case IdentityAttributes.speed:
        emit(state.copyWith(pendingSpeed: newPending));
      case IdentityAttributes.luck:
        emit(state.copyWith(pendingLuck: newPending));
      case IdentityAttributes.vitality:
        emit(state.copyWith(pendingVitality: newPending));
    }
  }

  Future<void> _onApplyStats(
    _ApplyStatsEvent event,
    Emitter<AvatarDetailBlocState> emit,
  ) async {
    final user = state.user;
    if (user == null) {
      return;
    }

    final dto = AvatarStatsAllocationDto(
      armor: user.armor + state.pendingArmor,
      strength: user.strength + state.pendingStrength,
      intelligence: user.intelligence + state.pendingIntelligence,
      speed: user.speed + state.pendingSpeed,
      luck: user.luck + state.pendingLuck,
      vitality: user.vitality + state.pendingVitality,
    );
    final result = await _profileFacade.applyAvatarStatsUseCase(dto);
    switch (result) {
      case Success():
        emit(
          state.copyWith(
            pendingArmor: 0,
            pendingStrength: 0,
            pendingIntelligence: 0,
            pendingSpeed: 0,
            pendingLuck: 0,
            pendingVitality: 0,
          ),
        );
        _snackBarService.showSnackBar(
          message: 'Avatar stats applied successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to apply avatar stats. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const AvatarDetailBlocEvent.applyStats());
          },
        );
    }
  }

  int _getCurrentDbStatValue(IdentityAttributes statType) {
    final user = state.user!;
    switch (statType) {
      case IdentityAttributes.armor:
        return user.armor;
      case IdentityAttributes.strength:
        return user.strength;
      case IdentityAttributes.intelligence:
        return user.intelligence;
      case IdentityAttributes.speed:
        return user.speed;
      case IdentityAttributes.luck:
        return user.luck;
      case IdentityAttributes.vitality:
        return user.vitality;
    }
  }

  int _getCurrentPendingValue(IdentityAttributes statType) {
    switch (statType) {
      case IdentityAttributes.armor:
        return state.pendingArmor;
      case IdentityAttributes.strength:
        return state.pendingStrength;
      case IdentityAttributes.intelligence:
        return state.pendingIntelligence;
      case IdentityAttributes.speed:
        return state.pendingSpeed;
      case IdentityAttributes.luck:
        return state.pendingLuck;
      case IdentityAttributes.vitality:
        return state.pendingVitality;
    }
  }
}
