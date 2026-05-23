import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/adventure_board/presentation/models/adventure_quest_view_data.dart';
import 'package:scope/features/adventure_board/presentation/pages/adventure_board_page/bloc/adventure_board_bloc.dart';
import 'package:scope/features/adventure_board/presentation/pages/adventure_quest_detail_page/adventure_quest_detail_page.dart';
import 'package:scope/features/adventure_board/presentation/widgets/adventure_journey_view.dart';
import 'package:scope/features/adventure_board/presentation/widgets/adventure_quest_card.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

const String _questBoardImageAsset =
    'lib/app/assets/images/quests/quest_board.png';

class AdventureBoardPage extends StatelessWidget {
  const AdventureBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<AdventureBoardBloc>()
            ..add(const AdventureBoardBlocEvent.watchQuests()),
      child: BlocBuilder<AdventureBoardBloc, AdventureBoardBlocState>(
        builder: _buildPage,
      ),
    );
  }

  Widget _buildPage(BuildContext context, AdventureBoardBlocState state) {
    switch (state.blocStatus) {
      case AdventureBoardBlocStatus.loading:
        return const PageRoot(
          title: 'Adventure Board',
          smallAppBar: true,
          body: Center(
            child: AppLoader(loadingMessage: 'Loading quests...'),
          ),
        );
      case AdventureBoardBlocStatus.error:
        return PageRoot(
          title: 'Adventure Board',
          smallAppBar: true,
          body: Center(
            child: TryAgainPlaceholder(
              message: 'Failed to load quests.',
              onTryAgain: () {
                context.read<AdventureBoardBloc>().add(
                  const AdventureBoardBlocEvent.retryWatch(),
                );
              },
            ),
          ),
        );
      case AdventureBoardBlocStatus.loaded:
        return _buildLoadedPage(context, state);
    }
  }

  Widget _buildLoadedPage(
    BuildContext context,
    AdventureBoardBlocState state,
  ) {
    final activeQuest = state.quests
        .where(
          (q) =>
              q.viewState == QuestViewState.timerRunning ||
              q.viewState == QuestViewState.readyToFight,
        )
        .firstOrNull;

    if (activeQuest != null) {
      return PageRoot(
        title: '',
        transparentAppBar: true,
        useCustomBackArrow: true,
        includePadding: false,
        body: AdventureJourneyView(
          viewData: activeQuest,
          isInFlight: state.inFlightQuestIds.contains(activeQuest.quest.id),
        ),
      );
    }

    return _QuestListView(state: state);
  }
}

class _QuestListView extends StatelessWidget {
  const _QuestListView({required this.state});

  final AdventureBoardBlocState state;

  @override
  Widget build(BuildContext context) {
    if (state.quests.isEmpty) {
      return PageRoot(
        title: 'Adventure Board',
        smallAppBarSubTitle: 'Its time for an adventure!',
        smallAppBar: true,
        includePadding: false,
        body: SingleChildScrollView(
          child: Column(
            children: [
              _buildBoardImage(),
              const SizedBox(height: AppSpacing.lg),
              const AppIcon(
                icon: Icons.explore_off_rounded,
                size: 64,
                color: AppColorType.textLight,
              ),
              const SizedBox(height: AppSpacing.md),
              AppText.body(
                'No quests available today.',
                colorType: AppColorType.textLight,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppText.small(
                'Create habits to unlock quests.',
                colorType: AppColorType.textLight,
              ),
            ],
          ),
        ),
      );
    }

    final visibleQuests = state.quests
        .where((q) => q.viewState != QuestViewState.completed)
        .toList();

    return PageRoot(
      title: 'Adventure Board',
      smallAppBarSubTitle: 'Its time for an adventure!',
      smallAppBar: true,
      includePadding: false,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBoardImage(),
            const SizedBox(height: AppSpacing.md),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(
                    'Let the adventure begin',
                    colorType: AppColorType.textPrimary,
                    boldText: true,
                    fontFamily: AppFontFamily.eightBitDragon,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppText.medium(
                    'Test your habit skills by fighting powerful monsters',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppText.small(
                    'You unlock one quest for each completed habit, so to unlock all daily quests you need to first complete your habits for the day. If you win you may receive a powerful items for your character as a reward. Some quests require habit companions, while other require only your avatar. So gear-up, it wont be easy!',
                    colorType: AppColorType.textLight,
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  AppContainer(
                    backgroundColor: AppColorType.container,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppIcon(
                          icon: Icons.bolt_rounded,
                          color: AppColorType.ternary,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        AppText.body(
                          '${state.availableActivations} Quest Passe${state.availableActivations == 1 ? '' : 's'}',
                          boldText: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xxs),

                  if (state.availableActivations == 0) ...[
                    const SizedBox(height: AppSpacing.sm),
                    AppContainer(
                      backgroundColor: AppColorType.containerDark,
                      padding: const EdgeInsets.all(AppSpacing.smx),
                      child: Row(
                        children: [
                          const AppIcon(
                            icon: Icons.info_outline,
                            size: 20,
                            color: AppColorType.textLight,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: AppText.medium(
                              'Complete any of your habits to earn a Quest pass and unlock daily quests.',
                              colorType: AppColorType.textLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: AppSpacing.sm),

                  if (visibleQuests.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.mdx),
                      child: Column(
                        children: [
                          const AppIcon(
                            icon: Icons.emoji_events_outlined,
                            size: 48,
                            color: AppColorType.ternary,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          AppText.body(
                            'The Quest board is empty',
                            colorType: AppColorType.textPrimary,
                            textAlign: TextAlign.center,
                            boldText: true,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          AppText.medium(
                            'New quests will appear throughout the day if anyone needs help. Until then, make sure to prepare Quest Passes by completing your habits!',
                            colorType: AppColorType.textLight,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSpacing.xl),
                        ],
                      ),
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: AppSpacing.sm),
                        AppText.medium(
                          'Available Quests',
                          colorType: AppColorType.textLight,
                          boldText: true,
                        ),
                        const SizedBox(height: AppSpacing.sm),

                        ...visibleQuests.map(
                          (viewData) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: AdventureQuestCard(
                              viewData: viewData,
                              isInFlight: state.inFlightQuestIds.contains(
                                viewData.quest.id,
                              ),
                              onTap: () => _onQuestTapped(context, viewData),
                            ),
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBoardImage() {
    return FadingEdge(
      isVertical: true,
      fadeStart: false,
      fadeFraction: 0.25,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AppImage.asset(
            assetPath: _questBoardImageAsset,
            width: constraints.maxWidth,
            fit: BoxFit.fitWidth,
          );
        },
      ),
    );
  }

  Future<void> _onQuestTapped(
    BuildContext context,
    AdventureQuestViewData viewData,
  ) async {
    final action = await AdventureQuestDetailRoute(
      questId: viewData.quest.id,
      viewState: viewData.viewState,
    ).push<QuestDetailAction>(context);

    if (action == null || !context.mounted) {
      return;
    }

    switch (action) {
      case QuestDetailAction.activate:
        context.read<AdventureBoardBloc>().add(
          AdventureBoardBlocEvent.activateQuest(quest: viewData.quest),
        );
      case QuestDetailAction.retry:
        context.read<AdventureBoardBloc>().add(
          AdventureBoardBlocEvent.retryQuest(quest: viewData.quest),
        );
    }
  }
}
