import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/connectivity/connectivity_bloc.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/arena/domain/usecases/buy_arena_entry_usecase.dart';
import 'package:scope/features/arena/presentation/modals/buy_arena_entry_modal.dart';
import 'package:scope/features/arena/presentation/pages/arena_page/bloc/arena_bloc.dart';
import 'package:scope/features/arena/presentation/widgets/arena_fight_history_card.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ArenaPage extends StatelessWidget {
  const ArenaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<ArenaBloc>()..add(const ArenaBlocEvent.started()),
        ),
        BlocProvider(create: (_) => getIt<ProfileBloc>()),
      ],
      child: const _ArenaPageContent(),
    );
  }
}

class _ArenaPageContent extends StatelessWidget {
  const _ArenaPageContent();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ConnectivityBloc, ConnectivityBlocState>(
      listenWhen: (previous, current) =>
          !previous.isConnected && current.isConnected,
      listener: (context, _) {
        context.read<ArenaBloc>().add(const ArenaBlocEvent.started());
      },
      child: BlocConsumer<ArenaBloc, ArenaBlocState>(
        listenWhen: (previous, current) =>
            previous.phase == ArenaBlocPhase.matchmaking &&
            current.phase == ArenaBlocPhase.loaded,
        listener: (context, state) async {
          final bloc = context.read<ArenaBloc>();
          final opponent = bloc.matchedOpponent;
          if (opponent == null) {
            return;
          }
          bloc.matchedOpponent = null;

          final isVictory = await const PvpBattleRoute(
            isArenaFight: true,
          ).push<bool>(context);

          if (context.mounted) {
            context.read<ArenaBloc>().add(
              ArenaBlocEvent.returnedFromBattle(
                isVictory: isVictory ?? false,
              ),
            );
          }
        },
        builder: (context, state) {
          return PageRoot(
            useCustomBackArrow: true,
            includePadding: false,
            transparentAppBar: true,
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, ArenaBlocState state) {
    final isConnected = context.watch<ConnectivityBloc>().state.isConnected;
    if (!isConnected) {
      return _buildOfflinePlaceholder();
    }

    if (state.phase == ArenaBlocPhase.loading) {
      return const Center(
        child: AppLoader(loadingMessage: 'Loading arena...'),
      );
    }

    if (state.phase == ArenaBlocPhase.loadError) {
      return _buildLoadErrorPlaceholder(context);
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          _buildArenaImage(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.lg),
                AppText.body(
                  'Welcome to the Arena!',
                  colorType: AppColorType.textPrimary,
                  boldText: true,
                  fontFamily: AppFontFamily.eightBitDragon,
                ),

                const SizedBox(height: AppSpacing.xs),

                AppText.medium(
                  'Fight a random player matched to your level',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(
                  'Compare your power with other players and climb the leaderboard to show off your consistency. You need a ticket to enter the arena. You can earn 4 tickets per day by writing any journal entry in the given day.',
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
                        '${state.availableCharges} Arena Ticket${state.availableCharges == 1 ? '' : 's'}',
                        boldText: true,
                      ),
                    ],
                  ),
                ),

                if (!state.hasJournalEntryToday) ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppContainer(
                    backgroundColor: AppColorType.containerDark,
                    padding: const EdgeInsets.all(AppSpacing.md),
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
                            'Write a journal entry to earn 4 arena tickets for today arena entry.',
                            colorType: AppColorType.textLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                if (state.availableCharges <= 0 && state.canBuyEntry) ...[
                  const SizedBox(height: AppSpacing.sm),
                  BlocBuilder<AuthBloc, AuthBlocState>(
                    builder: (context, authState) {
                      return BlocBuilder<ProfileBloc, ProfileBlocState>(
                        builder: (context, profileState) {
                          final avatarLevel =
                              profileState.userLevel?.level ?? 1;
                          final cost = calculateArenaEntryCost(avatarLevel);
                          final currentGold =
                              authState.currentUser?.goldAmount ?? 0;
                          final canAfford = currentGold >= cost;
                          return AppButton.largePrimary(
                            icon: Icons.bolt_rounded,
                            iconColor: AppColorType.ternary,
                            text: 'Buy Ticket ($cost gold)',
                            fullWidth: true,
                            backgroundColor: AppColorType.ternaryTransparent,
                            textColor: AppColorType.ternary,
                            overlayColor: AppColorType.ternary,
                            disabled: !canAfford,
                            onPressed: () async {
                              final confirmed = await BuyArenaEntryModal.show(
                                context,
                                avatarLevel: avatarLevel,
                              );
                              if ((confirmed ?? false) && context.mounted) {
                                context.read<ArenaBloc>().add(
                                  const ArenaBlocEvent.buyEntryRequested(),
                                );
                              }
                            },
                          );
                        },
                      );
                    },
                  ),
                ],

                const SizedBox(height: AppSpacing.sm),

                AppButton.largePrimary(
                  text: state.phase == ArenaBlocPhase.matchmaking
                      ? 'Finding opponent...'
                      : 'Enter Arena',
                  fullWidth: true,
                  isLoading: state.phase == ArenaBlocPhase.matchmaking,
                  disabled:
                      state.availableCharges <= 0 ||
                      state.phase == ArenaBlocPhase.matchmaking,
                  onPressed: () => context.read<ArenaBloc>().add(
                    const ArenaBlocEvent.fightRequested(),
                  ),
                ),

                if (state.phase == ArenaBlocPhase.error &&
                    state.errorMessage != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppText.small(
                    'Could not find an opponent. Please try again.',
                    colorType: AppColorType.error,
                    textAlign: TextAlign.center,
                  ),
                ],

                const SizedBox(height: AppSpacing.lg),

                _buildFightHistorySection(state),

                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFightHistorySection(ArenaBlocState state) {
    if (state.fightHistory.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Your Arena History',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.sm),
        ...state.fightHistory.map(
          (entry) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: ArenaFightHistoryCard(entry: entry),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadErrorPlaceholder(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText.title("Couldn't load arena"),
            const SizedBox(height: AppSpacing.sm),
            AppText.body(
              'Check your connection and try again.',
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton.largePrimary(
              text: 'Try Again',
              onPressed: () => context.read<ArenaBloc>().add(
                const ArenaBlocEvent.started(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOfflinePlaceholder() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText.title('No Connection'),
            const SizedBox(height: AppSpacing.sm),
            AppText.body(
              'The Arena is available only when online. Reconnect to check tickets, buy entries, and fight.',
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArenaImage() {
    return FadingEdge(
      isVertical: true,
      fadeStart: false,
      fadeFraction: 0.5,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AppImage.asset(
            assetPath: _merchantImageAsset,
            width: constraints.maxWidth,
            fit: BoxFit.fitWidth,
          );
        },
      ),
    );
  }
}

const String _merchantImageAsset =
    'lib/app/assets/images/arena/arena_landscape.png';
