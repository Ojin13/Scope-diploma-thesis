namespace Scope.Domain.Entities;

// Append only, never reorder or renumber. Stored rows hold the int value.
public enum RewardReason
{
    PastHabitCompletion = 0,
    HabitCompletion = 1,
    GoalCompletion = 2,
    JournalEntryCreation = 3,
    ShopPurchase = 4,
    QuestCompletion = 5,
    SellItem = 6,
    ArenaVictory = 7,
    ArenaEntryPurchase = 8,
    ShopReroll = 9,
    QuestRetry = 10,
    ChecklistCompletion = 11,
    AchievementCompletion = 12,
    EarlySubGoalUnlock = 13,
    InfocardCompletion = 14,
    DungeonVictory = 15,
    WishlistPurchase = 16,
    TaskCompletion = 17,

    // Inserted by the server when a batch would push the balance below zero.
    // Clamps the stored balance back to 0. Clients never send this.
    OverdrawReconciliation = 18,

    // Server side grant for one off gifts. Kept separate so it is easy to
    // tell apart from regular gameplay rewards in the ledger.
    Gift = 19,
}
