// Cutoff for hard-deleting ephemeral entities like DailyShopItem,
// AdventureQuest and ArenaFight. These regenerate daily so keeping
// tombstones would just bloat the database.
//
// Must stay at or above the backend cutoff in SyncChangesCommandHandler
// (currently 7 days). The extra day is a safety margin so a slow client
// never drops a row the server still considers live. Change one side,
// change the other.
const Duration ephemeralEntityRetention = Duration(days: 8);
