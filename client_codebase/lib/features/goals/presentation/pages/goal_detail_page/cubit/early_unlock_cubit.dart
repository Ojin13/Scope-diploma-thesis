import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';

part 'early_unlock_cubit.freezed.dart';

@freezed
sealed class EarlyUnlockState with _$EarlyUnlockState {
  const factory EarlyUnlockState({
    // keyed by premade goal id since the Goal entity may not exist yet
    @Default({}) Map<String, EarlyUnlockInfo> unlockInfoByGoalId,
  }) = _EarlyUnlockState;
}

class EarlyUnlockCubit extends Cubit<EarlyUnlockState> {
  EarlyUnlockCubit({
    required EarlySubGoalUnlockService earlySubGoalUnlockService,
  }) : _earlySubGoalUnlockService = earlySubGoalUnlockService,
       super(const EarlyUnlockState());

  final EarlySubGoalUnlockService _earlySubGoalUnlockService;

  // cached per goal, repeated calls are no-ops
  Future<void> loadUnlockInfo({
    required Goal parentGoal,
    required PremadeGoal premadeSubGoal,
  }) async {
    final cacheKey = premadeSubGoal.id;
    if (state.unlockInfoByGoalId.containsKey(cacheKey)) return;

    final info = await _earlySubGoalUnlockService.getUnlockInfo(
      parentGoal: parentGoal,
      premadeSubGoal: premadeSubGoal,
    );

    if (info != null && !isClosed) {
      emit(
        state.copyWith(
          unlockInfoByGoalId: {
            ...state.unlockInfoByGoalId,
            cacheKey: info,
          },
        ),
      );
    }
  }
}
