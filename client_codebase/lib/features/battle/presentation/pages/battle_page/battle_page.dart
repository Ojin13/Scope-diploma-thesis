import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/adventure_board/domain/usecases/dto/start_adventure_battle_dto.dart';
import 'package:scope/features/battle/domain/usecases/dto/start_battle_dto.dart';
import 'package:scope/features/battle/presentation/pages/battle_page/battle_page_content.dart';
import 'package:scope/features/battle/presentation/pages/battle_page/bloc/battle_bloc.dart';

// Full-screen battle page. Launched from the adventure board for quest battles or from a
// goal detail page for dungeon battles. Two battle modes: - **Adventure**: pass questId and
// optionally soldierIds - **Dungeon**: pass dungeonId, squadIndex, and soldierIds
class BattlePage extends StatelessWidget {
  const BattlePage({
    this.questId,
    this.dungeonId,
    this.squadIndex,
    this.soldierIds = const [],
    super.key,
  }) : assert(
         questId != null || dungeonId != null,
         'Either questId or dungeonId must be provided',
       );

  final String? questId;
  final String? dungeonId;
  final int? squadIndex;
  final List<String> soldierIds;

  @override
  Widget build(BuildContext context) {
    final BattleBlocEvent initEvent;
    if (questId != null) {
      initEvent = BattleBlocEvent.adventureBattleStarted(
        dto: StartAdventureBattleDto(
          questId: questId!,
          soldierIds: soldierIds,
        ),
      );
    } else {
      initEvent = BattleBlocEvent.battleStarted(
        dto: StartBattleDto(
          dungeonId: dungeonId!,
          squadIndex: squadIndex!,
          soldierIds: soldierIds,
        ),
      );
    }

    return BlocProvider(
      create: (_) => getIt<BattleBloc>()..add(initEvent),
      child: const BattlePageContent(),
    );
  }
}
