import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/presentation/widgets/formation_slot_row.dart';
import 'package:scope/features/adventure_board/presentation/widgets/soldier_selection_card.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_design/scope_design.dart';

// only shows soldiers from good habits, bad habit demons are hidden
class AdventureSoldierSelectionSheet extends StatefulWidget {
  const AdventureSoldierSelectionSheet({
    required this.quest,
    super.key,
  });

  final AdventureQuest quest;

  static Future<void> show(
    BuildContext context, {
    required AdventureQuest quest,
  }) {
    return BottomSheetService.showBottomSheet(
      scrollableContent: true,
      sheetExtend: 0.75,
      child: AdventureSoldierSelectionSheet(quest: quest),
    );
  }

  @override
  State<AdventureSoldierSelectionSheet> createState() =>
      _AdventureSoldierSelectionSheetState();
}

class _AdventureSoldierSelectionSheetState
    extends State<AdventureSoldierSelectionSheet> {
  // index 0 is back, last index is front, null means empty
  late final List<String?> _slots;

  @override
  void initState() {
    super.initState();
    _slots = List<String?>.filled(widget.quest.maxSoldiers, null);
  }

  int get _maxSelections => widget.quest.maxSoldiers;

  int get _selectedCount => _slots.where((id) => id != null).length;

  // left to right: back to front
  List<String> get _positionLabels => _maxSelections == 2
      ? ['Back', 'Front liner']
      : ['Back', 'Middle', 'Front liner'];

  List<Soldier> _getSoldiers(HabitBlocState habitState) {
    return habitState.habits
        .where(
          (h) => !h.isBadHabit && h.soldier != null && !h.soldier!.isDeleted,
        )
        .map((h) => h.soldier!)
        .toList();
  }

  bool _isSoldierSelected(String soldierId) => _slots.contains(soldierId);

  void _toggleSelection(String soldierId) {
    setState(() {
      final existingSlot = _slots.indexOf(soldierId);
      if (existingSlot != -1) {
        _slots[existingSlot] = null;
      } else {
        final emptySlot = _slots.indexOf(null);
        if (emptySlot != -1) {
          _slots[emptySlot] = soldierId;
        }
      }
    });
  }

  void _swapSlots(int fromSlot, int toSlot) {
    if (fromSlot == toSlot) return;
    setState(() {
      final temp = _slots[fromSlot];
      _slots[fromSlot] = _slots[toSlot];
      _slots[toSlot] = temp;
    });
  }

  void _startBattle() {
    Navigator.of(context).pop();
    // compact then reverse so index 0 maps to FormationPosition.back,
    // since FormationPosition.values is ordered front, middle, back
    final compactedIds = _slots.whereType<String>().toList();
    BattleRoute(
      questId: widget.quest.id,
      soldierIds: compactedIds.reversed.toList(),
    ).push<void>(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitBloc, HabitBlocState>(
      builder: (context, habitState) {
        final soldiers = _getSoldiers(habitState);
        final soldierMap = {
          for (final soldier in soldiers) soldier.id: soldier,
        };

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppText.body(
                  'Party Formation',
                  boldText: true,
                  bigBody: true,
                  colorType: AppColorType.textPrimary,
                  fontFamily: AppFontFamily.eightBitDragon,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxs),
            AppText.medium(
              'Choose up to $_maxSelections companions for battle',
              colorType: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.xxs),
            AppText.small(
              'This quest has 2 phases. First you have to beat the minions with your habit companions and only then will you face the boss with your user avatar.',
              colorType: AppColorType.textDark,
            ),
            const SizedBox(height: AppSpacing.md),
            FormationSlotRow(
              slots: _slots,
              positionLabels: _positionLabels,
              soldierMap: soldierMap,
              onSwap: _swapSlots,
            ),
            const SizedBox(height: AppSpacing.md),
            _buildContent(habitState, soldiers),
            const SizedBox(height: AppSpacing.md),
            _buildStartButton(),
          ],
        );
      },
    );
  }

  Widget _buildContent(HabitBlocState habitState, List<Soldier> soldiers) {
    if (habitState.status == GlobalHabitBlocStatus.error) {
      return AppText.body(
        'Failed to load companions.',
        colorType: AppColorType.errorLight,
      );
    }

    if (habitState.status == GlobalHabitBlocStatus.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (soldiers.isEmpty) {
      return AppText.body(
        'No companions available. Create good habits to recruit companions.',
        colorType: AppColorType.textLight,
      );
    }

    return Column(
      children: [
        for (final soldier in soldiers)
          SoldierSelectionCard(
            soldier: soldier,
            isSelected: _isSoldierSelected(soldier.id),
            onTap: () => _toggleSelection(soldier.id),
          ),
      ],
    );
  }

  Widget _buildStartButton() {
    return AppButton.largePrimary(
      text: 'Start Battle ($_selectedCount/$_maxSelections)',
      icon: Icons.play_arrow_rounded,
      fullWidth: true,
      disabled: _selectedCount == 0,
      onPressed: _startBattle,
    );
  }
}
