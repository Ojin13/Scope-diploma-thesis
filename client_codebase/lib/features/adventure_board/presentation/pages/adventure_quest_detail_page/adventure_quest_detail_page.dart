import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/pages/not_found_page.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart';
import 'package:scope/features/adventure_board/presentation/models/adventure_quest_view_data.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

enum QuestDetailAction { activate, retry }

class AdventureQuestDetailPage extends StatefulWidget {
  const AdventureQuestDetailPage({
    required this.questId,
    required this.viewState,
    super.key,
  });

  final String questId;
  final QuestViewState viewState;

  @override
  State<AdventureQuestDetailPage> createState() =>
      _AdventureQuestDetailPageState();
}

class _AdventureQuestDetailPageState extends State<AdventureQuestDetailPage> {
  AdventureQuest? _quest;
  bool _isLoading = true;
  bool _actionDispatched = false;

  @override
  void initState() {
    super.initState();
    _loadQuest();
  }

  void _dispatchAction(QuestDetailAction action) {
    if (_actionDispatched) {
      return;
    }
    setState(() => _actionDispatched = true);
    context.pop(action);
  }

  Future<void> _loadQuest() async {
    final result = await getIt<AdventureQuestRepository>().getById(
      widget.questId,
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _isLoading = false;
      switch (result) {
        case Success(:final value):
          _quest = value;
        case Failure():
          _quest = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const PageRoot(
        title: 'Quest Details',
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final quest = _quest;
    if (quest == null) {
      return const NotFoundPage(message: 'Quest not found.');
    }

    return PageRoot(
      includePadding: false,
      transparentAppBar: true,
      useCustomBackArrow: true,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildQuestImage(quest),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.lg),
                  AppText.title(
                    quest.name,
                    fontFamily: AppFontFamily.eightBitDragon,
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  AppText.body(
                    quest.description,
                    colorType: AppColorType.textLight,
                  ),
                  const SizedBox(height: AppSpacing.xs),

                  AppText.medium(
                    quest.hasSoldierPhase
                        ? 'This is a multi-phase quest, so you will need to fight your way through evil minions with your habit companions, before facing the boss with your avatar.'
                        : 'This is a boss fight only quest, so you will face the enemy only with your avatar without any habit companions.',
                    colorType: AppColorType.textDark,
                  ),
                  const SizedBox(height: AppSpacing.md),

                  _buildDetailsSection(quest),

                  const SizedBox(height: AppSpacing.sm),

                  _buildStateContent(context, quest),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestImage(AdventureQuest quest) {
    return FadingEdge(
      isVertical: true,
      fadeStart: false,
      fadeFraction: 0.25,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AppImage.asset(
            assetPath: quest.journeyImagePath,
            width: constraints.maxWidth,
            fit: BoxFit.fitWidth,
          );
        },
      ),
    );
  }

  Widget _buildDetailsSection(AdventureQuest quest) {
    return AppContainer(
      backgroundColor: AppColorType.containerDark,
      padding: const EdgeInsets.all(AppSpacing.smx),
      child: Column(
        children: [
          Row(
            children: [
              GoldAmount(
                customGoldAmount: quest.goldReward,
                coinSize: 18,
                customLabel: AppText.body(
                  'Gold reward',
                  colorType: AppColorType.textLight,
                  boldText: true,
                ),
              ),
              const Spacer(),
              AppText.body(
                '${quest.goldReward} Gold',
                colorType: AppColorType.textPrimary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildDetailRow(
            icon: Icons.timer_rounded,
            iconColor: AppColorType.textLight,
            label: 'Journey time',
            value: '${quest.timerMinutes} min',
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildDetailRow(
            icon: Icons.shield,
            iconColor: AppColorType.textLight,
            label: 'Battle type',
            value: quest.hasSoldierPhase ? 'Multi-Phase' : 'Boss fight only',
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required AppColorType iconColor,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        AppIcon(icon: icon, size: 18, color: iconColor),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: AppText.body(
            label,
            colorType: AppColorType.textLight,
            boldText: true,
          ),
        ),
        AppText.body(value, colorType: AppColorType.textPrimary),
      ],
    );
  }

  // only available, locked, and defeated reach this page. the rest are
  // filtered out by the board or replaced by the journey view.
  Widget _buildStateContent(BuildContext context, AdventureQuest quest) {
    return switch (widget.viewState) {
      QuestViewState.available => _buildAvailableContent(context),
      QuestViewState.locked => _buildLockedContent(),
      QuestViewState.defeated => _buildDefeatedContent(context, quest),
      QuestViewState.completed ||
      QuestViewState.timerRunning ||
      QuestViewState.readyToFight ||
      QuestViewState.blockedByActive => const SizedBox.shrink(),
    };
  }

  Widget _buildAvailableContent(BuildContext context) {
    return AppButton.largePrimary(
      text: 'Start Quest',
      icon: Icons.play_arrow_rounded,
      fullWidth: true,
      disabled: _actionDispatched,
      onPressed: () => _dispatchAction(QuestDetailAction.activate),
    );
  }

  Widget _buildLockedContent() {
    return AppContainer(
      backgroundColor: AppColorType.containerDark,
      padding: const EdgeInsets.all(AppSpacing.smx),
      child: Row(
        children: [
          const AppIcon(
            icon: Icons.lock_rounded,
            size: 20,
            color: AppColorType.textLight,
          ),
          const SizedBox(width: AppSpacing.smx),
          Expanded(
            child: AppText.medium(
              'You dont have any Quest passes so you cant start this quest. Complete any of your habits to get a quest pass.',
              colorType: AppColorType.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDefeatedContent(BuildContext context, AdventureQuest quest) {
    return BlocBuilder<AuthBloc, AuthBlocState>(
      builder: (context, authState) {
        final userGold = authState.currentUser?.goldAmount ?? 0;
        final canAfford = userGold >= quest.retryCost;

        return Column(
          children: [
            AppContainer(
              backgroundColor: AppColorType.containerDark,
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Row(
                children: [
                  const AppIcon(
                    icon: Icons.warning_rounded,
                    size: 20,
                    color: AppColorType.errorLight,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: AppText.medium(
                      'You were defeated. Get better gear, level up your habits and try again.',
                      colorType: AppColorType.textLight,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.md),
            AppButton.largePrimary(
              text: 'Retry for ${quest.retryCost} gold coins',
              icon: Icons.replay_rounded,
              iconPadding: const EdgeInsetsGeometry.only(right: AppSpacing.xs),
              fullWidth: true,
              disabled: !canAfford || _actionDispatched,
              onPressed: () => _dispatchAction(QuestDetailAction.retry),
            ),

            const SizedBox(height: AppSpacing.sm),

            if (!canAfford) ...[
              AppText.small(
                'Not enough gold to retry. Earn more gold in arena, shop, achievements or quests.',
                colorType: AppColorType.textDark,
              ),

              const SizedBox(height: AppSpacing.sm),

              Row(
                children: [
                  AppText.medium(
                    'Your current balance: ',
                    colorType: AppColorType.textLight,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  GoldAmount(
                    customLabel: AppText.medium(
                      '$userGold',
                      colorType: AppColorType.ternary,
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}
