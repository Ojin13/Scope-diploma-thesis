import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/bloc/dungeon_detail_bloc.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/widgets/dungeon_soldier_selection_sheet.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/scope_design.dart';

class DungeonStartBattleButton extends StatelessWidget {
  const DungeonStartBattleButton({required this.state, super.key});

  final DungeonDetailState state;

  @override
  Widget build(BuildContext context) {
    return AppButton.largePrimary(
      text: 'Enter Dungeon',
      icon: Icons.play_arrow_rounded,
      fullWidth: true,
      tallButton: true,
      onPressed: () {
        final bloc = context.read<DungeonDetailBloc>();
        final goal = context.read<GoalBloc>().state.allGoals.findById(
          bloc.goalId,
        );
        final allowedHabitIds = goal?.hierarchicalConnectedHabits
            .map((h) => h.id)
            .toSet();

        DungeonSoldierSelectionSheet.show(
          context,
          dungeonId: bloc.dungeonId,
          requiredPremadeHabitIds: state.requiredPremadeHabitIds,
          allowedHabitIds: allowedHabitIds,
        );
      },
    );
  }
}
