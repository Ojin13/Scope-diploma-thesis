import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/usecases/dto/publish_habit_dto.dart';
import 'package:scope_core/scope_core.dart';

part 'habit_publish_bloc.freezed.dart';
part 'habit_publish_bloc_event.dart';
part 'habit_publish_bloc_state.dart';

@injectable
class HabitPublishBloc
    extends Bloc<HabitPublishBlocEvent, HabitPublishBlocState> {
  HabitPublishBloc({required HabitFacade habitFacade})
    : _habitFacade = habitFacade,
      super(const HabitPublishBlocState()) {
    on<HabitPublishBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;

  Future<void> _onEvent(
    HabitPublishBlocEvent event,
    Emitter<HabitPublishBlocState> emit,
  ) async {
    await event.map(
      selectImage: (e) => _onSelectImage(e, emit),
      publishHabit: (e) => _onPublishHabit(e, emit),
    );
  }

  Future<void> _onSelectImage(
    _SelectImageEvent event,
    Emitter<HabitPublishBlocState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedImageData: event.imageData,
        selectedImageContentType: event.contentType,
      ),
    );
  }

  Future<void> _onPublishHabit(
    _PublishHabitEvent event,
    Emitter<HabitPublishBlocState> emit,
  ) async {
    // Validate that an image has been selected
    if (state.selectedImageData == null ||
        state.selectedImageContentType == null) {
      emit(
        state.copyWith(
          blocStatus: HabitPublishBlocStatus.error,
          errorMessage: 'Please select a banner image first',
        ),
      );
      return;
    }

    emit(state.copyWith(blocStatus: HabitPublishBlocStatus.loading));

    final dto = PublishHabitDto(
      habit: event.habit,
      imageData: state.selectedImageData!,
      contentType: state.selectedImageContentType!,
    );

    final result = await _habitFacade.publishHabitUseCase(dto);

    switch (result) {
      case Success(value: final response):
        emit(
          state.copyWith(
            blocStatus: HabitPublishBlocStatus.success,
            premadeHabitId: response.premadeHabitId,
          ),
        );
      case Failure(:final message):
        emit(
          state.copyWith(
            blocStatus: HabitPublishBlocStatus.error,
            errorMessage: message,
          ),
        );
    }
  }
}
