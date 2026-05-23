import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/services/habit_completion_cost_service.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_completion_log_dto.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit_completion_log_cubit.freezed.dart';
part 'habit_completion_log_cubit_state.dart';

@injectable
class HabitCompletionLogCubit extends Cubit<HabitCompletionLogCubitState> {
  HabitCompletionLogCubit({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
    required UserRepository userRepository,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       _userRepository = userRepository,
       super(const HabitCompletionLogCubitState());
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;
  final UserRepository _userRepository;

  Future<void> updateStateForDate({DateTime? selectedDate}) async {
    final date = selectedDate ?? MockableDate.localNow();
    final user = await _getCurrentUser();
    final avatarLevel = user == null
        ? 1
        : AvatarStatsService.calculateLevel(user);
    final cost = HabitCompletionCostService.calculateCost(date, avatarLevel);
    final currentGold = user?.goldAmount ?? 0;
    final canAfford = currentGold >= cost;

    emit(
      HabitCompletionLogCubitState(
        cost: cost,
        currentGold: currentGold,
        canAfford: canAfford,
      ),
    );
  }

  Future<AppUser?> _getCurrentUser() async {
    final userResult = await _userRepository.getCurrentUser();
    return switch (userResult) {
      Success(:final value) => value,
      Failure() => null,
    };
  }

  Future<void> submitCompletionLog({
    required Habit habit,
    required double logValue,
    required HabitUnit logUnit,
    required DateTime logTime,
    String? note,
  }) async {
    // The use-case computes and applies the cost itself (both the gold
    // deduction and the `logPrice` stamped on the log row), so there's
    // no need to pre-compute it here just for the DTO.
    final logResult = await _habitFacade.completeHabitUseCase(
      HabitCompletionLogDto(
        habit: habit,
        habitUnit: logUnit,
        quantity: logValue,
        logTime: logTime,
        note: note,
      ),
    );

    switch (logResult) {
      case Failure(:final message):
        {
          _snackBarService.showSnackBar(
            message: message,
            tryAgainCallback: () => submitCompletionLog(
              habit: habit,
              logValue: logValue,
              logUnit: logUnit,
              logTime: logTime,
              note: note,
            ),
            type: SnackBarType.error,
          );
        }
      case Success():
        {
          // Update state after successful log (gold may have been deducted)
          await updateStateForDate(selectedDate: logTime);

          _snackBarService.showSnackBar(
            message: 'Habit completion logged successfully!',
            type: SnackBarType.success,
          );
        }
    }
  }
}
