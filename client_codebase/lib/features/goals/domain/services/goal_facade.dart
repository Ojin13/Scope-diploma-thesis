import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/usecases/activate_goal_linked_habit_usecase.dart';
import 'package:scope/features/goals/domain/usecases/add_task_to_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/auto_complete_leaf_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/auto_unlock_sub_goals_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/add_goal_period_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/clone_premade_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/complete_infocard_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_goal_with_milestones_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_period_sub_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/delete_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/get_all_goals_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/get_goal_by_id_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/unlock_sub_goal_early_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/update_goal_settings_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/update_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/get_premade_goals_usecase.dart';
import 'package:scope/features/goals/domain/usecases/remove_task_from_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/trigger_goal_completion_usecase.dart';

@injectable
class GoalFacade {
  GoalFacade(
    this.createGoalUsecase,
    this.updateGoalUsecase,
    this.deleteGoalUsecase,
    this.getAllGoalsUsecase,
    this.triggerGoalCompletionUsecase,
    this.addTaskToGoalUsecase,
    this.removeTaskFromGoalUsecase,
    this.getPremadeGoalsUseCase,
    this.clonePremadeGoalUseCase,
    this.activateGoalLinkedHabitUsecase,
    this.autoUnlockSubGoalsUsecase,
    this.completeInfocardUsecase,
    this.checkLeafGoalAutoCompletionUsecase,
    this.createGoalWithMilestonesUsecase,
    this.addGoalPeriodUsecase,
    this.createPeriodSubGoalUsecase,
    this.updateGoalSettingsUsecase,
    this.getGoalByIdUsecase,
    this.unlockSubGoalEarlyUseCase,
  );
  final CreateGoalUsecase createGoalUsecase;
  final UpdateGoalUsecase updateGoalUsecase;
  final DeleteGoalUsecase deleteGoalUsecase;
  final GetAllGoalsUsecase getAllGoalsUsecase;
  final TriggerGoalCompletionUsecase triggerGoalCompletionUsecase;
  final AddTaskToGoalUsecase addTaskToGoalUsecase;
  final RemoveTaskFromGoalUsecase removeTaskFromGoalUsecase;
  final GetPremadeGoalsUseCase getPremadeGoalsUseCase;
  final ClonePremadeGoalUseCase clonePremadeGoalUseCase;
  final ActivateGoalLinkedHabitUsecase activateGoalLinkedHabitUsecase;
  final AutoUnlockSubGoalsUsecase autoUnlockSubGoalsUsecase;
  final CompleteInfocardUsecase completeInfocardUsecase;
  final CheckLeafGoalAutoCompletionUsecase checkLeafGoalAutoCompletionUsecase;
  final CreateGoalWithMilestonesUsecase createGoalWithMilestonesUsecase;
  final AddGoalPeriodUsecase addGoalPeriodUsecase;
  final CreatePeriodSubGoalUsecase createPeriodSubGoalUsecase;
  final UpdateGoalSettingsUsecase updateGoalSettingsUsecase;
  final GetGoalByIdUsecase getGoalByIdUsecase;
  final UnlockSubGoalEarlyUseCase unlockSubGoalEarlyUseCase;
}
