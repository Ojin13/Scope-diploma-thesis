import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope_core/utils/result.dart';

part 'habit_log_card_cubit.freezed.dart';
part 'habit_log_card_state.dart';

@injectable
class HabitLogCardCubit extends Cubit<HabitLogCardState> {
  HabitLogCardCubit({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       super(const HabitLogCardState.view());
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;

  void enterEditMode() {
    emit(const HabitLogCardState.edit());
  }

  void exitEditMode() {
    emit(const HabitLogCardState.view());
  }

  Future<void> updateLog({
    required HabitCompletionLog originalLog,
    required double logValue,
    required HabitUnit logUnit,
    String? note,
  }) async {
    final updatedLog = originalLog.copyWith(
      logValue: logValue,
      unitId: logUnit.id,
      logNote: note,
    );

    final result = await _habitFacade.updateHabitCompletionLogUseCase(
      updatedLog,
    );

    switch (result) {
      case Failure():
        {
          _snackBarService.showSnackBar(
            message: 'Failed to update log. Please try again.',
            tryAgainCallback: () => updateLog(
              originalLog: originalLog,
              logValue: logValue,
              logUnit: logUnit,
              note: note,
            ),
            type: SnackBarType.error,
          );
        }
      case Success():
        {
          _snackBarService.showSnackBar(
            message: 'Log updated successfully!',
            type: SnackBarType.success,
          );
          exitEditMode();
        }
    }
  }
}
