import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/services/goal_facade.dart';
import 'package:scope/features/goals/domain/usecases/dto/clone_premade_goal_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'premade_goal_detail_bloc.freezed.dart';
part 'premade_goal_detail_bloc_event.dart';
part 'premade_goal_detail_bloc_state.dart';

@injectable
class PremadeGoalDetailBloc
    extends Bloc<PremadeGoalDetailBlocEvent, PremadeGoalDetailBlocState> {
  PremadeGoalDetailBloc(this._goalFacade, this._snackBarService)
    : super(const PremadeGoalDetailBlocState()) {
    on<PremadeGoalDetailBlocEvent>(_onEvent);
  }

  final GoalFacade _goalFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    PremadeGoalDetailBlocEvent event,
    Emitter<PremadeGoalDetailBlocState> emit,
  ) async {
    switch (event) {
      case _LoadPremadeGoal(:final premadeGoalId):
        await _onLoadPremadeGoal(premadeGoalId, emit);
      case _CloneGoal(:final dto):
        await _onCloneGoal(dto, emit);
    }
  }

  Future<void> _onLoadPremadeGoal(
    String premadeGoalId,
    Emitter<PremadeGoalDetailBlocState> emit,
  ) async {
    emit(state.copyWith(status: PremadeGoalDetailBlocStatus.loading));

    final premadeGoalsResult = await _goalFacade.getPremadeGoalsUseCase.call(
      NoParams(),
    );
    final userGoalsResult = await _goalFacade.getAllGoalsUsecase.call(
      NoParams(),
    );

    if (premadeGoalsResult is Failure || userGoalsResult is Failure) {
      emit(state.copyWith(status: PremadeGoalDetailBlocStatus.error));
      _snackBarService.showSnackBar(
        message: 'Failed to load premade goal. Please try again.',
        type: SnackBarType.error,
      );
      return;
    }

    final premadeGoalsStream = premadeGoalsResult.getValue()!;
    final userGoalsStream = userGoalsResult.getValue()!;

    await emit.forEach(
      CombineLatestStream.combine2<
        List<PremadeGoal>,
        List<Goal>,
        PremadeGoalDetailBlocState
      >(
        premadeGoalsStream,
        userGoalsStream,
        (premadeGoals, userGoals) {
          // Find the specific premade goal
          final premadeGoal = premadeGoals.cast<PremadeGoal?>().firstWhere(
            (g) => g?.id == premadeGoalId,
            orElse: () => null,
          );

          if (premadeGoal == null) {
            // Dedupe stream-mapper log: only log on first transition into error.
            if (state.status != PremadeGoalDetailBlocStatus.error) {
              LoggerService.logError(
                'Premade goal with id $premadeGoalId not found',
              );
            }
            return state.copyWith(
              status: PremadeGoalDetailBlocStatus.error,
            );
          }

          // Find existing user goal cloned from this premade goal
          final existingGoal = userGoals.cast<Goal?>().firstWhere(
            (g) => g?.premadeGoalId == premadeGoalId,
            orElse: () => null,
          );

          return state.copyWith(
            status: PremadeGoalDetailBlocStatus.loaded,
            premadeGoal: premadeGoal,
            existingGoal: existingGoal,
          );
        },
      ),
      onData: (newState) => newState,
    );
  }

  Future<void> _onCloneGoal(
    ClonePremadeGoalDto dto,
    Emitter<PremadeGoalDetailBlocState> emit,
  ) async {
    emit(state.copyWith(status: PremadeGoalDetailBlocStatus.cloning));

    final result = await _goalFacade.clonePremadeGoalUseCase.call(dto);

    switch (result) {
      case Success(:final value):
        emit(state.copyWith(createdGoalId: value));

      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to clone goal. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(PremadeGoalDetailBlocEvent.cloneGoal(dto));
          },
        );
        emit(state.copyWith(status: PremadeGoalDetailBlocStatus.loaded));
    }
  }
}
