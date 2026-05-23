const String battleBackgroundBasePath = 'lib/app/assets/images/quests/';

const List<String> battleBackgroundNames = [
  'beach_quest.png',
  'burned_city_quest.png',
  'city_sewer_quest.png',
  'desert_quest.png',
  'elven_ruins_quest.png',
  'farm_quest.png',
  'goblin_camp_quest.png',
  'jungle_quest.png',
  'mines_quest.png',
  'snow_quest.png',
];

String getBattleBackgroundPath(int index) {
  final safeIndex = index % battleBackgroundNames.length;
  return '$battleBackgroundBasePath${battleBackgroundNames[safeIndex]}';
}
