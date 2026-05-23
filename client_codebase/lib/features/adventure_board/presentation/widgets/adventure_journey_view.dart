import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/presentation/models/adventure_quest_view_data.dart';
import 'package:scope/features/adventure_board/presentation/pages/adventure_board_page/bloc/adventure_board_bloc.dart';
import 'package:scope/features/adventure_board/presentation/widgets/adventure_soldier_selection_sheet.dart';
import 'package:scope/features/adventure_board/presentation/widgets/timer_progress_bar.dart';
import 'package:scope_design/scope_design.dart';

class AdventureJourneyView extends StatefulWidget {
  const AdventureJourneyView({
    required this.viewData,
    this.isInFlight = false,
    super.key,
  });

  final AdventureQuestViewData viewData;
  final bool isInFlight;

  @override
  State<AdventureJourneyView> createState() => _AdventureJourneyViewState();
}

class _AdventureJourneyViewState extends State<AdventureJourneyView> {
  Timer? _timer;

  AdventureQuest get _quest => widget.viewData.quest;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    final blackColor = appColors.getColor(AppColorType.black);

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(_quest.journeyImagePath, fit: BoxFit.cover),

        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                blackColor.withValues(alpha: 0.3),
                blackColor.withValues(alpha: 0.4),
                blackColor.withValues(alpha: 0.8),
              ],
            ),
          ),
        ),

        Column(
          children: [
            const Spacer(),

            AppContainer(
              roundBR: false,
              roundBL: false,
              largeRadius: true,
              backgroundOpacity: 0.5,
              backgroundColor: AppColorType.backgroundColor,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.sm),
                  AppText.title(
                    _quest.name,
                    textAlign: TextAlign.left,
                    boldText: true,
                    fontFamily: AppFontFamily.eightBitDragon,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppText.small(
                    _quest.description,
                    colorType: AppColorType.textLight,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  _buildProgressBar(),
                  const SizedBox(height: AppSpacing.sm),

                  if (_quest.isReadyToFight)
                    AppButton.largePrimary(
                      text: 'Start Battle',
                      icon: Icons.play_arrow_rounded,
                      fullWidth: true,
                      isLoading: widget.isInFlight,
                      loadingText: 'Starting...',
                      onPressed: () => _onStartFight(context),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppButton.text(
                        text: 'Cancel Quest',
                        icon: Icons.close_rounded,
                        smallText: true,
                        iconColor: AppColorType.textLight,
                        disabled: widget.isInFlight,
                        textColor: AppColorType.textLight,
                        onPressed: () => context.read<AdventureBoardBloc>().add(
                          AdventureBoardBlocEvent.cancelQuest(quest: _quest),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    final totalSeconds = kDebugMode ? 5 : _quest.timerMinutes * 60;
    return TimerProgressBar(
      endTimeUtc: _quest.timerEndTime!,
      totalDuration: Duration(seconds: totalSeconds),
      finishedLabel: 'Ready to Fight',
    );
  }

  void _onStartFight(BuildContext context) {
    if (_quest.hasSoldierPhase) {
      AdventureSoldierSelectionSheet.show(
        context,
        quest: _quest,
      );
    } else {
      BattleRoute(questId: _quest.id).push<void>(context);
    }
  }
}
