import 'package:scope/features/adventure_board/domain/models/adventure_quest_template.dart';

abstract class AdventureQuestTemplateRegistry {
  static const List<AdventureQuestTemplate> all = [
    ..._bossOnlyTemplates,
    ..._fullBattleTemplates,
  ];

  static const List<AdventureQuestTemplate> bossOnlyTemplates =
      _bossOnlyTemplates;

  static const List<AdventureQuestTemplate> fullBattleTemplates =
      _fullBattleTemplates;

  static final Map<String, AdventureQuestTemplate> _byId = {
    for (final t in all) t.templateId: t,
  };

  static AdventureQuestTemplate? getById(String templateId) =>
      _byId[templateId];

  static const List<AdventureQuestTemplate> _bossOnlyTemplates = [
    AdventureQuestTemplate(
      templateId: 'quest_stone_lair',
      journeyImageIndex: 0,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_dragon_den',
      journeyImageIndex: 1,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_lich_crypt',
      journeyImageIndex: 2,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_warchief_camp',
      journeyImageIndex: 3,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_beetle_nest',
      journeyImageIndex: 4,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_wolf_den',
      journeyImageIndex: 5,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_imp_domain',
      journeyImageIndex: 6,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_harpy_roost',
      journeyImageIndex: 7,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_orc_hold',
      journeyImageIndex: 8,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_wraith_tomb',
      journeyImageIndex: 9,
      timerMinutesMin: 5,
      timerMinutesMax: 20,
      maxSoldiers: 3,
      hasSoldierPhase: false,
    ),
  ];

  static const List<AdventureQuestTemplate> _fullBattleTemplates = [
    AdventureQuestTemplate(
      templateId: 'quest_goblin_raid',
      journeyImageIndex: 3,
      timerMinutesMin: 20,
      timerMinutesMax: 60,
      maxSoldiers: 3,
      hasSoldierPhase: true,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_undead_march',
      journeyImageIndex: 2,
      timerMinutesMin: 20,
      timerMinutesMax: 60,
      maxSoldiers: 3,
      hasSoldierPhase: true,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_forest_siege',
      journeyImageIndex: 0,
      timerMinutesMin: 20,
      timerMinutesMax: 60,
      maxSoldiers: 3,
      hasSoldierPhase: true,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_sky_assault',
      journeyImageIndex: 7,
      timerMinutesMin: 20,
      timerMinutesMax: 60,
      maxSoldiers: 2,
      hasSoldierPhase: true,
    ),
    AdventureQuestTemplate(
      templateId: 'quest_dark_coven',
      journeyImageIndex: 6,
      timerMinutesMin: 20,
      timerMinutesMax: 60,
      maxSoldiers: 3,
      hasSoldierPhase: true,
    ),
  ];
}
