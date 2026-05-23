import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';

enum QuestViewState {
  locked,
  available,
  blockedByActive,
  timerRunning,
  readyToFight,
  completed,
  defeated,
}

class AdventureQuestViewData {
  const AdventureQuestViewData({
    required this.quest,
    required this.viewState,
  });

  final AdventureQuest quest;
  final QuestViewState viewState;
}
