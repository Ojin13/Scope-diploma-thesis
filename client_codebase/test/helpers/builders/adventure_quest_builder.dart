import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';

class AdventureQuestBuilder {
  String _id = 'test-quest-id';
  String _name = 'Test Quest';
  final String _description = 'A test quest.';
  final String _templateId = 'quest_test';
  final String _journeyImagePath =
      'lib/app/assets/images/quests/beach_quest.png';
  AdventureQuestTier _tier = AdventureQuestTier.bossFightOnly;
  int _maxSoldiers = 3;
  bool _hasSoldierPhase = false;
  int _timerMinutes = 10;
  int? _avatarLevelAtActivation;
  DateTime? _timerEndTime;
  int _goldReward = 20;
  bool _isCompleted = false;
  bool _isVictory = false;
  bool _isDefeated = false;
  bool _isDeleted = false;
  DateTime _revealAt = DateTime.utc(2026, 2, 28);
  DateTime _createdAt = DateTime(2026, 2, 28);
  final DateTime _updatedAtUtc = DateTime.utc(2026, 2, 28);

  AdventureQuestBuilder withId(String id) {
    _id = id;
    return this;
  }

  AdventureQuestBuilder withName(String name) {
    _name = name;
    return this;
  }

  AdventureQuestBuilder withTier(AdventureQuestTier tier) {
    _tier = tier;
    return this;
  }

  AdventureQuestBuilder withTimerMinutes(int minutes) {
    _timerMinutes = minutes;
    return this;
  }

  AdventureQuestBuilder withAvatarLevelAtActivation(int level) {
    _avatarLevelAtActivation = level;
    return this;
  }

  AdventureQuestBuilder withTimerEndTime(DateTime? endTime) {
    _timerEndTime = endTime;
    return this;
  }

  AdventureQuestBuilder withGoldReward(int gold) {
    _goldReward = gold;
    return this;
  }

  AdventureQuestBuilder completed({bool isVictory = true}) {
    _isCompleted = true;
    _isVictory = isVictory;
    return this;
  }

  AdventureQuestBuilder defeated() {
    _isDefeated = true;
    return this;
  }

  AdventureQuestBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  AdventureQuestBuilder withSoldierPhase({int maxSoldiers = 3}) {
    _hasSoldierPhase = true;
    _maxSoldiers = maxSoldiers;
    return this;
  }

  AdventureQuestBuilder multiPhase() {
    _tier = AdventureQuestTier.multiPhase;
    _hasSoldierPhase = true;
    return this;
  }

  AdventureQuestBuilder withRevealAt(DateTime revealAt) {
    _revealAt = revealAt;
    return this;
  }

  AdventureQuestBuilder withCreatedAt(DateTime createdAt) {
    _createdAt = createdAt;
    return this;
  }

  AdventureQuest build() {
    return AdventureQuest(
      id: _id,
      name: _name,
      description: _description,
      templateId: _templateId,
      journeyImagePath: _journeyImagePath,
      tier: _tier,
      maxSoldiers: _maxSoldiers,
      hasSoldierPhase: _hasSoldierPhase,
      timerMinutes: _timerMinutes,
      avatarLevelAtActivation: _avatarLevelAtActivation,
      timerEndTime: _timerEndTime,
      goldReward: _goldReward,
      isCompleted: _isCompleted,
      isVictory: _isVictory,
      isDefeated: _isDefeated,
      isDeleted: _isDeleted,
      revealAt: _revealAt,
      createdAt: _createdAt,
      updatedAtUtc: _updatedAtUtc,
    );
  }
}
