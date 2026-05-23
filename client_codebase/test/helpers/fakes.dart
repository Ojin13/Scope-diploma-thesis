import 'package:mocktail/mocktail.dart';
import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope/features/goals/domain/usecases/dto/activate_goal_linked_habit_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/clone_premade_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_next_sub_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/delete_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_creation_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_update_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/link_task_to_goal_dto.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_banner_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_completion_log_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_modification_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/publish_habit_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/update_published_habit_dto.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_creation_dto.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_update_dto.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/usecases/dto/delete_project_dto.dart';
import 'package:scope/features/projects/domain/usecases/dto/project_update_dto.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/soldier_update_dto.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/stat_allocation_dto.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_parent_task_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_task_deadline_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/delete_task_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_completion_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_creation_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_modification_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/update_published_habit_request_dto.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_payload.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/complete_key_transfer_usecase.dart';

class FakeChecklistItem extends Fake implements ChecklistItem {}

class FakeTask extends Fake implements Task {}

class FakeGoal extends Fake implements Goal {}

class FakeInfocard extends Fake implements Infocard {}

class FakeTimePeriod extends Fake implements TimePeriod {}

class FakeAppUser extends Fake implements AppUser {}

class FakeHabit extends Fake implements Habit {}

class FakeHabitUnit extends Fake implements HabitUnit {}

class FakeHabitInterval extends Fake implements HabitInterval {}

class FakeHabitCompletionLog extends Fake implements HabitCompletionLog {}

class FakeJournalEntry extends Fake implements JournalEntry {}

class FakeSoldier extends Fake implements Soldier {}

class FakeUserEvent extends Fake implements UserEvent {}

class FakeUserAchievement extends Fake implements UserAchievement {}

class FakeDailyShopItem extends Fake implements DailyShopItem {}

class FakeAdventureQuest extends Fake implements AdventureQuest {}

class FakeInventoryEntry extends Fake implements InventoryEntry {}

class FakeItemInstance extends Fake implements ItemInstance {}

class FakeTaskCreationDto extends Fake implements TaskCreationDto {}

class FakeTaskModificationDto extends Fake implements TaskModificationDto {}

class FakeTaskCompletionDto extends Fake implements TaskCompletionDto {}

class FakeDeleteTaskDto extends Fake implements DeleteTaskDto {}

class FakeChangeParentTaskDto extends Fake implements ChangeParentTaskDto {}

class FakeChangeTaskDeadlineDto extends Fake implements ChangeTaskDeadlineDto {}

class FakeGoalCreationDto extends Fake implements GoalCreationDto {}

class FakeGoalUpdateDto extends Fake implements GoalUpdateDto {}

class FakeGoalCompletionDto extends Fake implements GoalCompletionDto {}

class FakeDeleteGoalDto extends Fake implements DeleteGoalDto {}

class FakeLinkTaskToGoalDto extends Fake implements LinkTaskToGoalDto {}

class FakeActivateGoalLinkedHabitDto extends Fake
    implements ActivateGoalLinkedHabitDto {}

class FakeCreateNextSubGoalDto extends Fake implements CreateNextSubGoalDto {}

class FakeJournalEntryCreationDto extends Fake
    implements JournalEntryCreationDto {}

class FakeJournalEntryUpdateDto extends Fake implements JournalEntryUpdateDto {}

class FakeSoldierUpdateDto extends Fake implements SoldierUpdateDto {}

class FakeApplyStatsDto extends Fake implements ApplyStatsDto {}

class FakePremadeHabit extends Fake implements PremadeHabit {}

class FakeHabitCreationDto extends Fake implements HabitCreationDto {}

class FakeHabitModificationDto extends Fake implements HabitModificationDto {}

class FakeHabitCompletionLogDto extends Fake implements HabitCompletionLogDto {}

class FakePublishHabitDto extends Fake implements PublishHabitDto {}

class FakeUpdatePublishedHabitDto extends Fake
    implements UpdatePublishedHabitDto {}

class FakeUpdateHabitBannerDto extends Fake implements UpdateHabitBannerDto {}

class FakeUpdatePublishedHabitRequestDto extends Fake
    implements UpdatePublishedHabitRequestDto {}

class FakeBaseModel extends Fake implements BaseModel {}

class FakeKeyTransferPayload extends Fake implements KeyTransferPayload {}

class FakeCompleteKeyTransferParams extends Fake
    implements CompleteKeyTransferParams {}

class FakeProject extends Fake implements Project {}

class FakeDeleteProjectDto extends Fake implements DeleteProjectDto {}

class FakeProjectUpdateDto extends Fake implements ProjectUpdateDto {}

class FakePremadeGoal extends Fake implements PremadeGoal {}

class FakePremadeTask extends Fake implements PremadeTask {}

class FakeClonePremadeGoalDto extends Fake implements ClonePremadeGoalDto {}
