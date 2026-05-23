import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/bloc/dungeon_detail_bloc.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/widgets/dungeon_cleared_banner.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/widgets/dungeon_hero_image.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/widgets/dungeon_info_section.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/widgets/dungeon_required_habits_section.dart';
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/widgets/dungeon_start_battle_button.dart';
import 'package:scope_design/scope_design.dart';

class DungeonDetailPage extends StatelessWidget {
  const DungeonDetailPage({
    required this.dungeonId,
    required this.goalId,
    super.key,
  });

  final String dungeonId;
  final String goalId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DungeonDetailBloc>()
        ..add(
          DungeonDetailEvent.initialize(
            dungeonId: dungeonId,
            goalId: goalId,
          ),
        ),
      child: const _DungeonDetailContent(),
    );
  }
}

class _DungeonDetailContent extends StatelessWidget {
  const _DungeonDetailContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DungeonDetailBloc, DungeonDetailState>(
      builder: (context, state) {
        return PageRoot(
          includePadding: false,
          transparentAppBar: true,
          useCustomBackArrow: true,
          body: switch (state.status) {
            DungeonDetailStatus.loading => const Center(
              child: AppLoader(loadingMessage: 'Loading dungeon...'),
            ),
            DungeonDetailStatus.error => Center(
              child: TryAgainPlaceholder(
                message: 'Failed to load dungeon',
                onTryAgain: () {
                  context.read<DungeonDetailBloc>().add(
                    DungeonDetailEvent.initialize(
                      dungeonId: context.read<DungeonDetailBloc>().dungeonId,
                      goalId: context.read<DungeonDetailBloc>().goalId,
                    ),
                  );
                },
              ),
            ),
            DungeonDetailStatus.loaded => SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const DungeonHeroImage(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: _buildContent(state),
                  ),
                ],
              ),
            ),
          },
        );
      },
    );
  }

  Widget _buildContent(DungeonDetailState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),
        if (state.dungeonName.isNotEmpty) ...[
          AppText.title(
            state.dungeonName,
            boldText: true,
            fontFamily: AppFontFamily.eightBitDragon,
          ),
          const SizedBox(height: AppSpacing.smx),
        ],
        if (state.dungeonDescription.isNotEmpty) ...[
          AppText.medium(
            state.dungeonDescription,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (state.isDungeonWon) ...[
          const DungeonClearedBanner(),
          const SizedBox(height: AppSpacing.lg),
        ],

        const SizedBox(height: AppSpacing.sm),
        DungeonInfoSection(state: state),
        const SizedBox(height: AppSpacing.lg),
        DungeonRequiredHabitsSection(state: state),
        if (state.requiredPremadeHabitIds.isNotEmpty)
          const SizedBox(height: AppSpacing.lg),
        if (!state.isDungeonWon) DungeonStartBattleButton(state: state),
        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }
}
