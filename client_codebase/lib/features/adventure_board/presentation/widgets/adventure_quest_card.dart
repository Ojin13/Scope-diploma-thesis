import 'package:flutter/material.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/presentation/models/adventure_quest_view_data.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

const String _scrollAsset = 'lib/app/assets/images/quests/scroll.png';
const String _scrollStampAsset =
    'lib/app/assets/images/quests/scroll_stamp.png';

class AdventureQuestCard extends StatelessWidget {
  const AdventureQuestCard({
    required this.viewData,
    required this.onTap,
    this.isInFlight = false,
    super.key,
  });

  final AdventureQuestViewData viewData;
  final VoidCallback onTap;
  final bool isInFlight;

  AdventureQuest get _quest => viewData.quest;

  bool get _useStampScroll => _quest.tier == AdventureQuestTier.multiPhase;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isInFlight ? 0.5 : 1.0,
      child: AppContainer(
        onTap: isInFlight ? null : onTap,
        backgroundColor: AppColorType.containerDark,
        largeRadius: true,
        child: Row(
          children: [
            Image.asset(
              _useStampScroll ? _scrollStampAsset : _scrollAsset,
              width: 80,
              height: 80,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  right: AppSpacing.smx,
                  top: AppSpacing.sm,
                  bottom: AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.small(
                      _quest.tier == AdventureQuestTier.multiPhase
                          ? 'Multi-Phase Quest'
                          : 'Boss Fight Quest',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      colorType: AppColorType.ternaryDeep,
                      boldText: true,
                    ),

                    const SizedBox(height: AppSpacing.xxs),

                    AppText.body(
                      _quest.name,
                      boldText: true,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: AppSpacing.xxs),

                    AppText.medium(
                      _quest.description,
                      colorType: AppColorType.textLight,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    if (_quest.isDefeated) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Row(
                        children: [
                          const AppIcon(
                            icon: Icons.close_rounded,
                            color: AppColorType.errorLight,
                            size: AppSpacing.md,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          AppText.small(
                            'Failed Quest - try again',
                            colorType: AppColorType.errorLight,
                            boldText: true,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
