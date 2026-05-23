import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart';
import 'package:scope/features/battle/domain/usecases/crud/check_dungeon_won_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/get_dungeon_recommended_level_usecase.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_repository.dart';

@injectable
class DungeonDetailFacade {
  DungeonDetailFacade(
    this.checkDungeonWonUseCase,
    this.dungeonFightRepository,
    this.premadeDungeonRepository,
    this.premadeHabitRepository,
    this.getDungeonRecommendedLevelUseCase,
  );

  final CheckDungeonWonUseCase checkDungeonWonUseCase;
  final DungeonFightRepository dungeonFightRepository;
  final PremadeDungeonRepository premadeDungeonRepository;
  final PremadeHabitRepository premadeHabitRepository;
  final GetDungeonRecommendedLevelUseCase getDungeonRecommendedLevelUseCase;
}
