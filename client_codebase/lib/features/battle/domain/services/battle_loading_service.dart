import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/services/battle_setup_service.dart';
import 'package:scope/features/battle/domain/usecases/dto/soldier_load_result.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// Shared loading logic for battle use-cases. Provides user loading and soldier loading for
// both dungeon battles and adventure quest battles.
@injectable
class BattleLoadingService {
  BattleLoadingService(
    this._habitRepository,
    this._battleSetupService,
    this._userRepository,
  );

  final HabitRepository _habitRepository;
  final BattleSetupService _battleSetupService;
  final UserRepository _userRepository;

  Future<AppUser?> loadCurrentUser() async {
    final result = await _userRepository.getCurrentUser();
    switch (result) {
      case Success(:final value):
        if (value == null) {
          LoggerService.logError('No current user found for battle session');
          return null;
        }
        return value;
      case Failure(:final message):
        LoggerService.logError('Failed to load current user: $message');
        return null;
    }
  }

  Future<SoldierLoadResult?> loadPlayerSoldiers(
    List<String> soldierIds,
  ) async {
    final streamResult = _habitRepository.getHydratedStream();
    switch (streamResult) {
      case Failure(:final message):
        LoggerService.logError(
          'Failed to get hydrated habits for battle: $message',
        );
        return null;
      case Success(:final value):
        final habits = await value.first;

        final allCompletionLogs = <HabitCompletionLog>[];
        for (final habit in habits) {
          allCompletionLogs.addAll(habit.completionLogs);
        }

        final soldierMap = <String, Soldier>{};
        for (final habit in habits) {
          if (habit.soldier != null && !habit.soldier!.isDeleted) {
            soldierMap[habit.soldier!.id] = habit.soldier!;
          }
        }

        final playerUnits = <BattleUnit>[];
        const positions = FormationPosition.values;

        for (var i = 0; i < soldierIds.length; i++) {
          final soldier = soldierMap[soldierIds[i]];
          if (soldier == null) {
            LoggerService.logError(
              'Soldier ${soldierIds[i]} not found in hydrated habits',
            );
            return null;
          }
          final habitHpPercent = (soldier.currentHp / soldier.maxHp).clamp(
            0.0,
            1.0,
          );
          playerUnits.add(
            _battleSetupService.soldierToBattleUnit(
              soldier: soldier,
              position: positions[i],
              habitHpPercent: habitHpPercent,
            ),
          );
        }

        return SoldierLoadResult(
          battleUnits: playerUnits,
          completionLogs: allCompletionLogs,
        );
    }
  }
}
