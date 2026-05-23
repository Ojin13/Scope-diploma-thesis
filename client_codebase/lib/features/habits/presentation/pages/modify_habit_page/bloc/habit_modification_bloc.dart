import 'dart:async';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_banner_usecase.dart';
import 'package:scope_core/scope_core.dart';

part 'habit_modification_bloc_event.dart';
part 'habit_modification_bloc_state.dart';
part 'habit_modification_bloc.freezed.dart';

@injectable
class HabitModificationBloc
    extends Bloc<HabitModificationBlocEvent, HabitModificationBlocState> {
  HabitModificationBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       super(const HabitModificationBlocState()) {
    on<HabitModificationBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    HabitModificationBlocEvent event,
    Emitter<HabitModificationBlocState> emit,
  ) async {
    await event.map(
      deleteHabit: (e) => _onDeleteHabit(e, emit),
      resetHabit: (e) => _onResetHabit(e, emit),
      unlinkPremadeHabit: (e) => _onUnlinkPremadeHabit(e, emit),
      loadHabits: (e) => _onLoadHabits(e, emit),
      selectBannerImage: (e) => _onSelectBannerImage(e, emit),
      uploadBannerImage: (e) => _onUploadBannerImage(e, emit),
    );
  }

  Future<void> _onLoadHabits(
    _LoadHabitsEvent event,
    Emitter<HabitModificationBlocState> emit,
  ) async {
    emit(state.copyWith(blocStatus: HabitModificationBlocStatus.loading));

    // Get premade habits stream (already hydrated from repository)
    final premadeHabitsResult = await _habitFacade.getPremadeHabitsUseCase(
      NoParams(),
    );
    final premadeHabitsStream = premadeHabitsResult.getOrDefault(
      Stream<List<PremadeHabit>>.value([]),
    );

    // Get all habits stream to watch for changes (e.g., isPublic status)
    final allHabitsResult = await _habitFacade.getAllHabitsUseCase(NoParams());
    final allHabitsStream = allHabitsResult.getOrDefault(
      Stream<List<Habit>>.value([]),
    );

    // Combine both streams to reactively update when any changes
    final combinedStream =
        CombineLatestStream.combine2<
          List<PremadeHabit>,
          List<Habit>,
          ({PremadeHabit? premadeHabit, Habit? existingHabit})
        >(premadeHabitsStream, allHabitsStream, (premadeHabits, allHabits) {
          // Find the existing habit by ID if provided
          Habit? existingHabit;
          if (event.existingHabitId != null) {
            existingHabit = allHabits.cast<Habit?>().firstWhere(
              (habit) => habit?.id == event.existingHabitId,
              orElse: () => null,
            );
          }

          // Find the premade habit
          PremadeHabit? premadeHabit;
          if (event.premadeHabitIdToUpdate != null) {
            // If premadeHabitIdToUpdate is provided, use it directly
            premadeHabit = premadeHabits.cast<PremadeHabit?>().firstWhere(
              (habit) => habit?.id == event.premadeHabitIdToUpdate,
              orElse: () => null,
            );
          } else if (existingHabit?.premadeHabitId != null) {
            // Otherwise, find by existing habit's premadeHabitId
            premadeHabit = premadeHabits.cast<PremadeHabit?>().firstWhere(
              (habit) => habit?.id == existingHabit!.premadeHabitId,
              orElse: () => null,
            );
          }

          return (premadeHabit: premadeHabit, existingHabit: existingHabit);
        });

    await emit.forEach(
      combinedStream,
      onData: (data) {
        return state.copyWith(
          blocStatus: HabitModificationBlocStatus.success,
          existingHabit: data.existingHabit,
          connectedPremadeHabit: data.premadeHabit,
        );
      },
    );
  }

  Future<void> _onDeleteHabit(
    _DeleteHabitEvent event,
    Emitter<HabitModificationBlocState> emit,
  ) async {
    final result = await _habitFacade.deleteHabitUseCase(event.habit);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit deleted successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete habit.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(HabitModificationBlocEvent.deleteHabit(event.habit));
          },
        );
    }
  }

  Future<void> _onResetHabit(
    _ResetHabitEvent event,
    Emitter<HabitModificationBlocState> emit,
  ) async {
    final result = await _habitFacade.resetHabitUseCase(event.habit);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit reset successfully. Starting fresh!',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to reset habit.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(HabitModificationBlocEvent.resetHabit(event.habit));
          },
        );
    }
  }

  Future<void> _onUnlinkPremadeHabit(
    _UnlinkPremadeHabitEvent event,
    Emitter<HabitModificationBlocState> emit,
  ) async {
    final result = await _habitFacade.unlinkPremadeHabitUseCase(event.habit);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit unlinked successfully. You can now fully edit it.',
          type: SnackBarType.success,
        );
        // Reload habits to reflect the changes
        if (state.existingHabit != null) {
          add(
            HabitModificationBlocEvent.loadHabits(
              existingHabitId: state.existingHabit!.id,
            ),
          );
        }
      case Failure(:final message):
        _snackBarService.showSnackBar(
          message: message.isNotEmpty ? message : 'Failed to unlink habit.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(HabitModificationBlocEvent.unlinkPremadeHabit(event.habit));
          },
        );
    }
  }

  Future<void> _onSelectBannerImage(
    _SelectBannerImageEvent event,
    Emitter<HabitModificationBlocState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedBannerImageData: event.imageData,
        selectedBannerImageContentType: event.contentType,
      ),
    );
  }

  Future<void> _onUploadBannerImage(
    _UploadBannerImageEvent event,
    Emitter<HabitModificationBlocState> emit,
  ) async {
    if (state.selectedBannerImageData == null ||
        state.selectedBannerImageContentType == null) {
      _snackBarService.showSnackBar(
        message: 'Please select a banner image first',
        type: SnackBarType.error,
      );
      return;
    }

    emit(state.copyWith(isUploadingBanner: true));

    final dto = UpdateHabitBannerDto(
      premadeHabitId: event.premadeHabitId,
      imageData: state.selectedBannerImageData!,
      contentType: state.selectedBannerImageContentType!,
    );

    final result = await _habitFacade.updateHabitBannerUseCase(dto);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Banner image updated successfully.',
          type: SnackBarType.success,
        );

        // Clear selected image after successful upload
        emit(
          state.copyWith(
            isUploadingBanner: false,
            selectedBannerImageData: null,
            selectedBannerImageContentType: null,
          ),
        );

      // Reload habits to reflect the updated banner

      case Failure():
        emit(state.copyWith(isUploadingBanner: false));
        _snackBarService.showSnackBar(
          message: 'Failed to update banner image. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(
              HabitModificationBlocEvent.uploadBannerImage(
                premadeHabitId: event.premadeHabitId,
              ),
            );
          },
        );
    }
  }
}
