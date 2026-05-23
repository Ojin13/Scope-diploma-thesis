import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/presentation/modals/reset_habit_modals.dart';
import 'package:scope/features/habits/presentation/pages/habit_log_list_page/bloc/habit_log_list_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/log_card/bloc/habit_log_card_cubit.dart';
import 'package:scope/features/habits/presentation/widgets/log_card/habit_log_card.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/bloc/habit_units_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class HabitLogListPage extends StatelessWidget {
  const HabitLogListPage({required this.habitId, super.key});

  final String habitId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (blocContext) =>
              getIt<HabitLogListBloc>()
                ..add(HabitLogListBlocEvent.watchHabit(habitId)),
        ),
        BlocProvider(create: (blocContext) => getIt<HabitUnitsBloc>()),
      ],
      child: BlocBuilder<HabitLogListBloc, HabitLogListBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: 'Habit completion history',
            smallAppBarSubTitle: state.habit?.name ?? '',
            smallAppBar: true,
            actions: [
              if (state.hasAnyLogs) ...[
                AppIconButton(
                  icon: Icons.auto_delete_rounded,
                  size: AppSpacing.lg,
                  iconColor: AppColorType.textLight,
                  onPressed: () {
                    ResetHabitModal.showResetHabitConfirmationDialog(
                      context,
                      state.habit!,
                      () {
                        // Proceed to reset habit
                        context.read<HabitLogListBloc>().add(
                          HabitLogListBlocEvent.resetHabit(state.habit!),
                        );
                      },
                    );
                  },
                ),
              ],
            ],
            body: _buildPageBlocStateTree(state, context),
          );
        },
      ),
    );
  }

  Widget _buildPageBlocStateTree(
    HabitLogListBlocState state,
    BuildContext context,
  ) {
    switch (state.blocStatus) {
      case HabitLogListBlocStatus.loading:
        return _buildLoadingBody();
      case HabitLogListBlocStatus.error:
        return _buildErrorBody(context);
      case HabitLogListBlocStatus.loaded:
        return _buildLogListPage(state, context);
    }
  }

  Widget _buildLogListPage(HabitLogListBlocState state, BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        _buildSearchField(context),
        const SizedBox(height: AppSpacing.smx),
        _buildSortControl(state, context),
        const SizedBox(height: AppSpacing.md),

        if (state.completionLogs.isEmpty) ...[
          _buildNoResultsFound(state),
        ] else ...[
          Expanded(
            child: ListView.builder(
              itemCount: state.completionLogs.length,
              itemBuilder: (context, index) {
                final log = state.completionLogs[index];
                return BlocProvider(
                  create: (context) => getIt<HabitLogCardCubit>(),
                  child: HabitLogCard(
                    key: ValueKey(log.id),
                    log: log,
                    connectedHabit: state.habit!,
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildNoResultsFound(HabitLogListBlocState state) {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIcon(
              icon: Icons.history_rounded,
              size: 64,
              color: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.md),
            AppText.body(
              state.searchQuery.isEmpty
                  ? 'No completion logs yet.'
                  : 'No results found for "${state.searchQuery}".',
              colorType: AppColorType.textLight,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return AppTextField(
      showSearchIcon: true,
      labelText: 'Search by note',
      customFillColorType: AppColorType.inputColor,
      showConstantBorder: true,
      constantBorderColor: AppColorType.containerDecoration,
      onChanged: (value) {
        context.read<HabitLogListBloc>().add(
          HabitLogListBlocEvent.updateSearchQuery(value),
        );
      },
    );
  }

  Widget _buildSortControl(HabitLogListBlocState state, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: AppText.body(
            'Sort logs by:',
            boldText: true,
            colorType: AppColorType.textLight,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        Row(
          children: [
            AppButton.smallPrimary(
              text: 'Newest first',
              smallText: true,
              icon: Icons.arrow_downward_rounded,
              iconColor: state.sortOrder == LogSortOrder.newestFirst
                  ? AppColorType.primary
                  : AppColorType.textLight,
              backgroundColor: state.sortOrder == LogSortOrder.newestFirst
                  ? AppColorType.primaryTransparent
                  : AppColorType.transparent,
              textColor: state.sortOrder == LogSortOrder.newestFirst
                  ? AppColorType.primary
                  : AppColorType.textLight,
              showBorder: state.sortOrder != LogSortOrder.newestFirst,
              borderColor: AppColorType.textDark,
              onPressed: () {
                context.read<HabitLogListBloc>().add(
                  const HabitLogListBlocEvent.changeSortOrder(
                    LogSortOrder.newestFirst,
                  ),
                );
              },
            ),
            const SizedBox(width: AppSpacing.sm),
            AppButton.smallPrimary(
              text: 'Oldest first',
              smallText: true,
              icon: Icons.arrow_upward_rounded,
              iconColor: state.sortOrder == LogSortOrder.oldestFirst
                  ? AppColorType.primary
                  : AppColorType.textLight,
              backgroundColor: state.sortOrder == LogSortOrder.oldestFirst
                  ? AppColorType.primaryTransparent
                  : AppColorType.transparent,
              textColor: state.sortOrder == LogSortOrder.oldestFirst
                  ? AppColorType.primary
                  : AppColorType.textLight,
              showBorder: state.sortOrder != LogSortOrder.oldestFirst,
              borderColor: AppColorType.textDark,
              onPressed: () {
                context.read<HabitLogListBloc>().add(
                  const HabitLogListBlocEvent.changeSortOrder(
                    LogSortOrder.oldestFirst,
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return Center(
      child: TryAgainPlaceholder(
        message: 'Error loading habit logs',
        onTryAgain: () {
          context.read<HabitLogListBloc>().add(
            HabitLogListBlocEvent.watchHabit(habitId),
          );
        },
      ),
    );
  }

  Widget _buildLoadingBody() {
    return const Center(child: AppLoader(loadingMessage: 'Loading habit logs'));
  }
}
