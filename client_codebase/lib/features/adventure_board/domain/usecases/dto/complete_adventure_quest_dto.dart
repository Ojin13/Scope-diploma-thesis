import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';

class CompleteAdventureQuestDto {
  const CompleteAdventureQuestDto({
    required this.quest,
    required this.isVictory,
  });

  final AdventureQuest quest;
  final bool isVictory;
}
