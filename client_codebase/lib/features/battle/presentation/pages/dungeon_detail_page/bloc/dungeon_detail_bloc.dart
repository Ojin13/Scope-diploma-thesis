import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/services/dungeon_detail_facade.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

part 'dungeon_detail_bloc.freezed.dart';
part 'dungeon_detail_bloc_event.dart';
part 'dungeon_detail_bloc_state.dart';

@injectable
class DungeonDetailBloc extends Bloc<DungeonDetailEvent, DungeonDetailState> {
  DungeonDetailBloc(DungeonDetailFacade facade)
    : _facade = facade,
      super(const DungeonDetailState()) {
    on<_Initialize>(_onInitialize);
    on<_LoadPremadeHabitNames>(_onLoadPremadeHabitNames);
    on<_LoadRecommendedLevel>(_onLoadRecommendedLevel);
  }

  final DungeonDetailFacade _facade;

  String _dungeonId = '';
  String _goalId = '';

  String get dungeonId => _dungeonId;
  String get goalId => _goalId;

  Future<void> _onInitialize(
    _Initialize event,
    Emitter<DungeonDetailState> emit,
  ) async {
    _dungeonId = event.dungeonId;
    _goalId = event.goalId;

    add(DungeonDetailEvent.loadRecommendedLevel(event.dungeonId));

    final wonResult = _facade.checkDungeonWonUseCase.call(event.dungeonId);
    final dungeonResult = _facade.premadeDungeonRepository.watchHydratedById(
      event.dungeonId,
    );
    final fightResult = _facade.dungeonFightRepository.watchByDungeonId(
      event.dungeonId,
    );

    final wonStream = switch (wonResult) {
      Success(:final value) => value,
      Failure() => Stream.value(false),
    };
    final dungeonStream = switch (dungeonResult) {
      Success(:final value) => value,
      Failure() => Stream<PremadeDungeon?>.value(null),
    };
    final fightStream = switch (fightResult) {
      Success(:final value) => value,
      Failure() => Stream<List<DungeonFight>>.value([]),
    };

    final combined = CombineLatestStream.combine3(
      wonStream,
      dungeonStream,
      fightStream,
      (
        bool isWon,
        PremadeDungeon? dungeon,
        List<DungeonFight> fights,
      ) => _CombinedData(
        isWon: isWon,
        dungeonName: dungeon?.name ?? '',
        dungeonDescription: dungeon?.description ?? '',
        requiredPremadeHabitIds: dungeon?.requiredPremadeHabitIds ?? [],
        numberOfAttempts: fights.isNotEmpty ? fights.first.numberOfAttempts : 0,
      ),
    );

    await emit.forEach(
      combined,
      onData: (data) {
        if (data.requiredPremadeHabitIds.isNotEmpty &&
            state.premadeHabits.isEmpty) {
          add(
            DungeonDetailEvent.loadPremadeHabitNames(
              data.requiredPremadeHabitIds,
            ),
          );
        }

        return state.copyWith(
          status: DungeonDetailStatus.loaded,
          isDungeonWon: data.isWon,
          dungeonName: data.dungeonName,
          dungeonDescription: data.dungeonDescription,
          requiredPremadeHabitIds: data.requiredPremadeHabitIds,
          numberOfAttempts: data.numberOfAttempts,
        );
      },
      onError: (error, stackTrace) {
        LoggerService.logError(
          'Error watching dungeon detail',
          error,
          stackTrace,
        );
        return state.copyWith(status: DungeonDetailStatus.error);
      },
    );
  }

  Future<void> _onLoadPremadeHabitNames(
    _LoadPremadeHabitNames event,
    Emitter<DungeonDetailState> emit,
  ) async {
    final habits = <String, PremadeHabit>{};
    for (final id in event.premadeHabitIds) {
      final result = await _facade.premadeHabitRepository.getById(id);
      switch (result) {
        case Success(:final value):
          habits[id] = value;
        case Failure():
          LoggerService.logError('Failed to load premade habit $id');
      }
    }

    emit(state.copyWith(premadeHabits: habits));
  }

  Future<void> _onLoadRecommendedLevel(
    _LoadRecommendedLevel event,
    Emitter<DungeonDetailState> emit,
  ) async {
    final level = await _facade.getDungeonRecommendedLevelUseCase(
      event.dungeonId,
    );
    emit(state.copyWith(recommendedLevel: level));
  }
}

// Internal data class for the combined stream result.
class _CombinedData {
  const _CombinedData({
    required this.isWon,
    required this.dungeonName,
    required this.dungeonDescription,
    required this.requiredPremadeHabitIds,
    required this.numberOfAttempts,
  });

  final bool isWon;
  final String dungeonName;
  final String dungeonDescription;
  final List<String> requiredPremadeHabitIds;
  final int numberOfAttempts;
}
