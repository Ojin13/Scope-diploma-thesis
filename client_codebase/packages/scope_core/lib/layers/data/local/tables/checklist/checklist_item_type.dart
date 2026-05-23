import 'package:flutter/material.dart';

// Items shown in the onboarding checklist. Each one maps to a concrete
// action the user should try.
// Stored and sent by name (camelCase), so reordering is fine but
// renaming a value breaks existing rows and the backend.
enum ChecklistItemType {
  createCustomHabit,
  getPremadeHabit,
  getBadHabit,
  createFirstTask,
  createFirstProject,
  createFirstCustomGoal,
  startFirstPremadeGoal,
  saveRecoveryKey,
  writeUnguidedJournalEntry,
  writeGuidedJournalEntry,
  allocateSoldierSkillPoints,
  equipFirstItem,
  defeatPlayerInArena,
  completeFirstAdventureQuest,
  buyFirstShopItem,
  addWishlistItem,
}

// Static definition for a checklist item. Same for every user so it
// lives in code, not the database.
class ChecklistItemDefinition {
  const ChecklistItemDefinition({
    required this.displayOrder,
    required this.goldReward,
    required this.expReward,
  });

  final int displayOrder;
  final int goldReward;
  final int expReward;
}

// Definitions keyed by type. The DB only stores completion state.
const checklistDefinitions = <ChecklistItemType, ChecklistItemDefinition>{
  ChecklistItemType.createCustomHabit: ChecklistItemDefinition(
    displayOrder: 1,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.getPremadeHabit: ChecklistItemDefinition(
    displayOrder: 2,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.getBadHabit: ChecklistItemDefinition(
    displayOrder: 3,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.createFirstTask: ChecklistItemDefinition(
    displayOrder: 4,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.createFirstProject: ChecklistItemDefinition(
    displayOrder: 5,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.createFirstCustomGoal: ChecklistItemDefinition(
    displayOrder: 6,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.startFirstPremadeGoal: ChecklistItemDefinition(
    displayOrder: 7,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.saveRecoveryKey: ChecklistItemDefinition(
    displayOrder: 8,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.writeUnguidedJournalEntry: ChecklistItemDefinition(
    displayOrder: 9,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.writeGuidedJournalEntry: ChecklistItemDefinition(
    displayOrder: 10,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.allocateSoldierSkillPoints: ChecklistItemDefinition(
    displayOrder: 11,
    goldReward: 30,
    expReward: 10,
  ),
  ChecklistItemType.equipFirstItem: ChecklistItemDefinition(
    displayOrder: 12,
    goldReward: 20,
    expReward: 10,
  ),
  ChecklistItemType.defeatPlayerInArena: ChecklistItemDefinition(
    displayOrder: 13,
    goldReward: 45,
    expReward: 10,
  ),
  ChecklistItemType.completeFirstAdventureQuest: ChecklistItemDefinition(
    displayOrder: 14,
    goldReward: 50,
    expReward: 10,
  ),
  ChecklistItemType.buyFirstShopItem: ChecklistItemDefinition(
    displayOrder: 15,
    goldReward: 15,
    expReward: 10,
  ),
  ChecklistItemType.addWishlistItem: ChecklistItemDefinition(
    displayOrder: 16,
    goldReward: 15,
    expReward: 10,
  ),
};

extension ChecklistItemTypeX on ChecklistItemType {
  String get displayLabel {
    switch (this) {
      case ChecklistItemType.createCustomHabit:
        return 'Create a custom habit';
      case ChecklistItemType.getPremadeHabit:
        return 'Get a premade habit';
      case ChecklistItemType.getBadHabit:
        return 'Track a bad habit';
      case ChecklistItemType.createFirstTask:
        return 'Create your first task';
      case ChecklistItemType.createFirstProject:
        return 'Create your first project';
      case ChecklistItemType.createFirstCustomGoal:
        return 'Create your first custom goal';
      case ChecklistItemType.startFirstPremadeGoal:
        return 'Start your first premade goal';
      case ChecklistItemType.saveRecoveryKey:
        return 'Save your recovery key';
      case ChecklistItemType.writeUnguidedJournalEntry:
        return 'Write your first journal entry';
      case ChecklistItemType.writeGuidedJournalEntry:
        return 'Write a guided journal entry';
      case ChecklistItemType.allocateSoldierSkillPoints:
        return 'Allocate skill points';
      case ChecklistItemType.equipFirstItem:
        return 'Equip your first item';
      case ChecklistItemType.defeatPlayerInArena:
        return 'Defeat another player in the arena';
      case ChecklistItemType.completeFirstAdventureQuest:
        return 'Complete your first adventure quest';
      case ChecklistItemType.buyFirstShopItem:
        return 'Buy your first item in the shop';
      case ChecklistItemType.addWishlistItem:
        return 'Add a wishlist item';
    }
  }

  String get displayDescription {
    switch (this) {
      case ChecklistItemType.createCustomHabit:
        return 'Habits are the core of Scope - they represent the daily and '
            'weekly actions that shape who you become. A custom habit lets you '
            'track anything that matters to you, from morning workouts to '
            'reading before bed. You can set your own frequency, choose a '
            'tracking unit, and watch your streaks grow over time.';
      case ChecklistItemType.getPremadeHabit:
        return 'Not sure where to start? The premade habit library offers a '
            'curated collection of habits across categories like health, '
            'productivity, and mindfulness. Each comes pre-configured with '
            'sensible defaults so you can start tracking right away without '
            'worrying about setup';
      case ChecklistItemType.getBadHabit:
        return 'Bad habits work differently from regular ones - instead of '
            'building a streak by doing them, you build a streak by avoiding '
            'them. Tracking a bad habit helps you become aware of patterns '
            'and gives you a concrete way to measure progress as you reduce '
            'unwanted behaviors like excessive screen time or snacking.';
      case ChecklistItemType.createFirstTask:
        return 'Tasks are one-off actions you want to get done within a '
            'specific time period - today, this week, this month, or this '
            'year. Unlike habits which repeat, tasks are things you check '
            'off and move on. You can break them into sub-tasks, link them '
            'to goals, and assign them to projects to stay organized.';
      case ChecklistItemType.createFirstProject:
        return 'Projects let you group related tasks and journal entries '
            'together. Whether it is a work initiative, a side project, or '
            'a life area like "Fitness" or "Learning", projects keep things '
            'organized so your task list does not become an overwhelming '
            'wall of unrelated items.';
      case ChecklistItemType.createFirstCustomGoal:
        return 'Goals give your habits a bigger purpose. While habits are '
            'about daily actions, goals let you define what you are working '
            'toward - whether it is running a marathon, learning a language, '
            'or finishing a personal project. You can break goals into '
            'sub-goals and link tasks to them to track your progress.';
      case ChecklistItemType.startFirstPremadeGoal:
        return 'Premade goals are structured plans designed to guide you '
            'step by step toward a specific outcome. Each comes with '
            'sub-goals, linked tasks, specialized guided journaling and articles '
            'that help you learn along the way. Premade goals are ideal for you '
            'if you need a proven roadmap to achieve something.';
      case ChecklistItemType.saveRecoveryKey:
        return 'All your personal data in Scope is encrypted end-to-end, '
            'which means only you can read it. Your recovery key is the '
            'backup to your encryption key - without it, if you lose access '
            'to your device, your data cannot be recovered by anyone, '
            'including us. Saving it takes just a moment and protects '
            'everything you have built.';
      case ChecklistItemType.writeUnguidedJournalEntry:
        return 'The journal is your private space to reflect on your day, '
            'capture thoughts, or work through challenges. Unguided entries '
            'are completely free-form - there are no prompts or structure, '
            'just you and a blank page. Regular journaling has been shown to '
            'improve self-awareness and help process emotions.';
      case ChecklistItemType.writeGuidedJournalEntry:
        return 'Guided journal entries provide thoughtful prompts that help '
            'you reflect more deeply. Instead of staring at a blank page, '
            'you pick a question set and answer the prompts one by one. '
            'This is especially helpful if you are new to journaling or '
            'want a more structured way to process your thoughts and '
            'experiences.';
      case ChecklistItemType.allocateSoldierSkillPoints:
        return 'Both your avatar and each of your companions earn skill '
            'points as they level up. You can allocate those points into '
            'different stats to shape how they perform in combat - a tanky '
            'frontliner, a high-damage mage, or anything in between. Try it '
            'on your avatar in the profile screen or on any companion from '
            'its habit page.';
      case ChecklistItemType.equipFirstItem:
        return 'Items you buy from the shop go into your inventory, but '
            'they do not boost your stats until you equip them on your '
            'avatar. Your avatar has multiple equipment slots - helmet, '
            'chest, hands, feet, and accessories - and each equipped item '
            'provides stat bonuses that affect how your companions perform '
            'in combat.';
      case ChecklistItemType.defeatPlayerInArena:
        return 'The Arena is where your avatar faces off one-on-one against '
            'another player in PvP combat. Matches are auto-assigned '
            'from players near your level - no browsing required. Each fight '
            'costs a ticket; you get 4 free tickets a day by writing a '
            'journal entry, and you can buy more with gold. Winning earns '
            'you gold and shows you how other players have built their '
            'avatars, giving you ideas for your own gear and class '
            'progression.';
      case ChecklistItemType.completeFirstAdventureQuest:
        return 'The Adventure Board offers PvE combat encounters that '
            'refresh regularly. Each quest pits your companions against '
            'enemies with varying class, difficulty and rewards. '
            'Completing quests earns you gold for the shop. Plus you may find '
            'special items and gear on your journey!';
      case ChecklistItemType.buyFirstShopItem:
        return 'The shop is where you spend the gold you earn from habits, '
            'quests, and arena victories. You can buy items and equipment '
            'that boost your avatar stats. The shop inventory refreshes daily, '
            'so check back once in a while for new deals.';
      case ChecklistItemType.addWishlistItem:
        return 'The wishlist is your personal reward system. Add real-life '
            'things you want - a new book, a nice dinner, a day trip - and '
            'assign them a silver price. As you complete tasks and log '
            'habits, you earn silver that you can spend on these rewards. '
            'It is a way to turn your productivity into tangible treats '
            'for yourself.';
    }
  }

  IconData get displayIcon {
    switch (this) {
      case ChecklistItemType.createCustomHabit:
        return Icons.add_circle_outline_rounded;
      case ChecklistItemType.getPremadeHabit:
        return Icons.library_add_rounded;
      case ChecklistItemType.getBadHabit:
        return Icons.do_not_disturb_on_rounded;
      case ChecklistItemType.createFirstTask:
        return Icons.task_alt_rounded;
      case ChecklistItemType.createFirstProject:
        return Icons.folder_rounded;
      case ChecklistItemType.createFirstCustomGoal:
        return Icons.flag_rounded;
      case ChecklistItemType.startFirstPremadeGoal:
        return Icons.explore_rounded;
      case ChecklistItemType.saveRecoveryKey:
        return Icons.vpn_key_rounded;
      case ChecklistItemType.writeUnguidedJournalEntry:
        return Icons.edit_note_rounded;
      case ChecklistItemType.writeGuidedJournalEntry:
        return Icons.quiz_rounded;
      case ChecklistItemType.allocateSoldierSkillPoints:
        return Icons.auto_awesome_rounded;
      case ChecklistItemType.equipFirstItem:
        return Icons.shield_rounded;
      case ChecklistItemType.defeatPlayerInArena:
        return Icons.sports_mma_rounded;
      case ChecklistItemType.completeFirstAdventureQuest:
        return Icons.map_rounded;
      case ChecklistItemType.buyFirstShopItem:
        return Icons.shopping_cart_rounded;
      case ChecklistItemType.addWishlistItem:
        return Icons.card_giftcard_rounded;
    }
  }
}
