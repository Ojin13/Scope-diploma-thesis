import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/connectivity/connectivity_bloc.dart';
import 'package:scope/app/ui/templates/hero_parallax_layout.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/leaderboard/presentation/pages/leaderboard_page/bloc/leaderboard_bloc.dart';
import 'package:scope/features/leaderboard/presentation/widgets/leaderboard_row.dart';
import 'package:scope_design/scope_design.dart';

const String _hallOfFameImageAsset =
    'lib/app/assets/images/leaderboard/hall_of_fame.png';

const double _heroImageHeight = 265;
const double _heroSectionHeight = 350;
const double _estimatedRowHeight = 60;

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<LeaderboardBloc>()..add(const LeaderboardBlocEvent.started()),
      child: const _LeaderboardPageContent(),
    );
  }
}

class _LeaderboardPageContent extends StatefulWidget {
  const _LeaderboardPageContent();

  @override
  State<_LeaderboardPageContent> createState() =>
      _LeaderboardPageContentState();
}

class _LeaderboardPageContentState extends State<_LeaderboardPageContent> {
  final GlobalKey _currentUserKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<HeroParallaxLayoutState> _heroLayoutKey = GlobalKey();

  void _scrollToCurrentUser(LeaderboardBlocState state) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) {
        return;
      }
      final currentUserId = context.read<AuthBloc>().state.currentUser?.id;
      if (currentUserId == null) {
        _scrollController.jumpTo(0);
        _heroLayoutKey.currentState?.updateHeroOpacity();
        return;
      }

      final index = state.entries.indexWhere((e) => e.id == currentUserId);
      if (index == -1) {
        _scrollController.jumpTo(0);
        _heroLayoutKey.currentState?.updateHeroOpacity();
        return;
      }

      final targetOffset = _heroSectionHeight + (index * _estimatedRowHeight);
      final viewportHeight = _scrollController.position.viewportDimension;
      final centeredOffset =
          targetOffset - (viewportHeight / 2) + (_estimatedRowHeight / 2);
      final clampedOffset = centeredOffset.clamp(
        0.0,
        _scrollController.position.maxScrollExtent,
      );
      _scrollController.jumpTo(clampedOffset);
      _heroLayoutKey.currentState?.updateHeroOpacity();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = context.read<AuthBloc>().state.currentUser?.id;

    return PageRoot(
      title: '',
      transparentAppBar: true,
      includePadding: false,
      useCustomBackArrow: true,
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<LeaderboardBloc, LeaderboardBlocState>(
              listenWhen: (previous, current) =>
                  previous.entries != current.entries,
              listener: (context, state) {
                _scrollToCurrentUser(state);
              },
              builder: (context, state) {
                return HeroParallaxLayout(
                  key: _heroLayoutKey,
                  heroHeight: _heroSectionHeight,
                  scrollController: _scrollController,
                  heroChild: SizedBox(
                    height: _heroSectionHeight,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: FadingEdge(
                            isVertical: true,
                            fadeStart: false,
                            fadeFraction: 0.35,
                            child: AppImage.asset(
                              assetPath: _hallOfFameImageAsset,
                              width: MediaQuery.sizeOf(context).width,
                              height: _heroImageHeight,
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: AppSpacing.sm,
                              horizontal: AppSpacing.md,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppText.title(
                                  'Hall of Fame',
                                  colorType: AppColorType.textPrimary,
                                  fontFamily: AppFontFamily.eightBitDragon,
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                AppText.body(
                                  'See how you rank against other players around the world. Stay consistent with your goals and habits and reach the top!',
                                  colorType: AppColorType.textLight,
                                ),
                                const SizedBox(height: AppSpacing.sm),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 1000.ms),
                  slivers: _buildContentSlivers(context, state, currentUserId),
                );
              },
            ),
          ),

          BlocBuilder<LeaderboardBloc, LeaderboardBlocState>(
            builder: (context, state) {
              if (state.blocStatus != LeaderboardBlocStatus.loaded) {
                return const SizedBox.shrink();
              }
              return _buildPaginationBar(context, state);
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _buildContentSlivers(
    BuildContext context,
    LeaderboardBlocState state,
    String? currentUserId,
  ) {
    final isConnected = context.watch<ConnectivityBloc>().state.isConnected;

    if (!isConnected) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            children: [
              AppContainer(
                backgroundColor: AppColorType.backgroundColor,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppText.title('No Connection'),
                        const SizedBox(height: AppSpacing.sm),
                        AppText.body(
                          'Leaderboard is available only when online.',
                          colorType: AppColorType.textLight,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ];
    }

    if (state.blocStatus == LeaderboardBlocStatus.initial ||
        state.blocStatus == LeaderboardBlocStatus.loading) {
      return [
        const SliverFillRemaining(
          hasScrollBody: false,
          child: AppContainer(
            backgroundColor: AppColorType.backgroundColor,
            child: Center(
              child: AppLoader(loadingMessage: 'Loading leaderboard...'),
            ),
          ),
        ),
      ];
    }

    if (state.blocStatus == LeaderboardBlocStatus.error) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: AppContainer(
            backgroundColor: AppColorType.backgroundColor,
            child: Center(
              child: TryAgainPlaceholder(
                message: 'Failed to load leaderboard.',
                onTryAgain: () {
                  context.read<LeaderboardBloc>().add(
                    const LeaderboardBlocEvent.started(),
                  );
                },
              ),
            ),
          ),
        ),
      ];
    }

    if (state.entries.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: AppContainer(
            backgroundColor: AppColorType.backgroundColor,
            child: Center(
              child: AppText.body(
                'No players found.',
                colorType: AppColorType.textLight,
              ),
            ),
          ),
        ),
      ];
    }

    return [
      SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final entry = state.entries[index];
            final isCurrentUser = entry.id == currentUserId;
            return Column(
              children: [
                if (index == 0) ...[
                  const AppContainer(
                    customRadius: 100,
                    backgroundColor: AppColorType.backgroundColor,
                    width: double.infinity,
                    height: 10,
                    roundBL: false,
                    roundBR: false,
                    child: SizedBox.shrink(),
                  ),
                ],
                AppContainer(
                      key: isCurrentUser ? _currentUserKey : null,
                      customRadius: 0,
                      backgroundColor: AppColorType.backgroundColor,
                      child: LeaderboardRow(
                        entry: entry,
                        isCurrentUser: isCurrentUser,
                      ),
                    )
                    .animate()
                    .fadeIn(
                      duration: 400.ms,
                      delay: (25 * index).ms,
                    )
                    .slideY(
                      begin: 0.1,
                      end: 0,
                      duration: 400.ms,
                      delay: (25 * index).ms,
                      curve: Curves.easeOut,
                    ),
              ],
            );
          },
          childCount: state.entries.length,
        ),
      ),
      const SliverFillRemaining(
        hasScrollBody: false,
        child: AppContainer(
          backgroundColor: AppColorType.backgroundColor,
        ),
      ),
    ];
  }

  Widget _buildPaginationBar(
    BuildContext context,
    LeaderboardBlocState state,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.sm,
      ),
      child: Row(
        children: [
          Row(
            children: [
              if (!state.isOnFirstPage)
                AppButton.text(
                  text: 'Top 10',
                  showBorder: true,
                  smallText: true,
                  icon: Icons.emoji_events_outlined,
                  iconPadding: const EdgeInsetsGeometry.only(
                    right: AppSpacing.xxs,
                  ),
                  iconSize: AppSpacing.md,
                  onPressed: () {
                    context.read<LeaderboardBloc>().add(
                      const LeaderboardBlocEvent.jumpToTop(),
                    );
                  },
                ),
              if (!state.isCurrentUserVisible) ...[
                const SizedBox(width: AppSpacing.sm),
                AppButton.text(
                  text: 'Back to me',
                  showBorder: true,
                  smallText: true,
                  icon: Icons.person_outline,
                  iconPadding: const EdgeInsetsGeometry.only(
                    right: AppSpacing.xxs,
                  ),
                  iconSize: AppSpacing.md,
                  onPressed: () {
                    context.read<LeaderboardBloc>().add(
                      const LeaderboardBlocEvent.jumpToMe(),
                    );
                  },
                ),
              ],
            ],
          ),

          const Spacer(),

          if (state.hasPreviousPage)
            AppIconButton(
              onPressed: () {
                context.read<LeaderboardBloc>().add(
                  const LeaderboardBlocEvent.previousPage(),
                );
              },
              icon: Icons.chevron_left,
            ),
          if (!state.hasPreviousPage) const SizedBox(width: 48),
          AppText.medium(
            'Page ${state.currentPage} of ${state.totalPages}',
            colorType: AppColorType.textLight,
          ),
          if (state.hasNextPage)
            AppIconButton(
              onPressed: () {
                context.read<LeaderboardBloc>().add(
                  const LeaderboardBlocEvent.nextPage(),
                );
              },
              icon: Icons.chevron_right,
            ),
          if (!state.hasNextPage) const SizedBox(width: 48),
        ],
      ),
    );
  }
}
