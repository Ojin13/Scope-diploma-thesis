using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.WhatsNew;
using Scope.Infrastructure.Entities.WhatsNew;

namespace Scope.Infrastructure.Database.Seeding;

public static class WhatsNewSeeder
{
    // Add new entries here. After editing, regenerate the EF migration so the
    // diff ships as InsertData / UpdateData in a new migration.
    private static readonly DateTime ReleaseAnnouncementPublishedAt = new(
        2026,
        4,
        16,
        10,
        0,
        0,
        DateTimeKind.Utc
    );

    private static readonly DateTime DiscordPromoPublishedAt = new(
        2026,
        4,
        16,
        14,
        0,
        0,
        DateTimeKind.Utc
    );

    private static readonly DateTime Release101PublishedAt = new(
        2026,
        4,
        16,
        16,
        0,
        0,
        DateTimeKind.Utc
    );

    private static readonly DateTime RewardSyncIncidentPublishedAt = new(
        2026,
        4,
        17,
        12,
        0,
        0,
        DateTimeKind.Utc
    );

    private static readonly DateTime Release102PublishedAt = new(
        2026,
        4,
        18,
        12,
        0,
        0,
        DateTimeKind.Utc
    );

    private static readonly DateTime Release103PublishedAt = new(
        2026,
        4,
        20,
        12,
        0,
        0,
        DateTimeKind.Utc
    );

    private static readonly DateTime Release104PublishedAt = new(
        2026,
        4,
        25,
        12,
        0,
        0,
        DateTimeKind.Utc
    );

    public static void SeedWhatsNewItems(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<WhatsNewItemEntity>()
            .HasData(
                new WhatsNewItemEntity
                {
                    Id = "whatsnew-release-1-0-0",
                    Title = "Welcome to Scope v1.0.0!",
                    Body =
                        "We're excited to roll out the **initial release** of Scope.\n\n"
                        + "This is an **alpha build** - you will likely run into bugs or rough edges "
                        + "as you explore the app. Please be patient while we smooth things out.\n\n"
                        + "If you hit something broken or behaving unexpectedly, please send us a report "
                        + "through the **bug report form** on the homepage. Every report helps us ship a more "
                        + "stable experience for everyone.\n\n"
                        + "We'd also love to hear your ideas for **features you'd like to see added or changed** - "
                        + "your feedback shapes where Scope goes next. Drop your thoughts through the bug "
                        + "report form as well, or share them with us in our Discord community.\n\n"
                        + "Thanks for being one of our earliest adventurers!",
                    PublishedAt = ReleaseAnnouncementPublishedAt,
                    Type = WhatsNewType.Changelog,
                    CreatedAt = ReleaseAnnouncementPublishedAt,
                    UpdatedAt = ReleaseAnnouncementPublishedAt,
                    IsDeleted = false,
                },
                new WhatsNewItemEntity
                {
                    Id = "whatsnew-discord-invite",
                    Title = "Join our Discord community",
                    Body =
                        "Want to stay up to date with the latest news, feature drops, and roadmap updates?\n\n"
                        + "Join our **Discord server** to connect with other players, share feedback, "
                        + "and help us shape the future of Scope!\n\n"
                        + "[Join the Discord](https://discord.gg/wqpGZMrwMF)",
                    PublishedAt = DiscordPromoPublishedAt,
                    Type = WhatsNewType.Promo,
                    CreatedAt = DiscordPromoPublishedAt,
                    UpdatedAt = DiscordPromoPublishedAt,
                    IsDeleted = false,
                },
                new WhatsNewItemEntity
                {
                    Id = "whatsnew-release-1-0-1",
                    Title = "Version 1.0.1",
                    Body =
                        "Our first round of fixes and improvements is here. Thanks to everyone who sent us reports - please keep them coming!\n\n"
                        + "- Fixed free Quest Pass bug created by exploiting give-up feature. Credits: Martin Lachky\n"
                        + "- Added possibility to expand preview of sub-goals on the premade journey detail page.\n"
                        + "- Improved indication of required fields on the new custom habit page.\n"
                        + "- Fixed missing default values on the new custom habit page.\n"
                        + "- Decreased dodge change of flying monsters.\n"
                        + "- Taunt skill now also moves the knight to the front position. Credits: noiskitrap\n"
                        + "- Fixed arena matchmaking logic to prevent unbalanced fights.\n"
                        + "- Lowered Arena Ticket and Quest retry cost by 25%.\n"
                        + "- Added missing Stone Golem image.\n"
                        + "- Fixed delete account flow that was causing weird redirects to sync page.\n"
                        + "- Improved UX of the habit companion card to make it more readable.\n"
                        + "- Added checklist banner highlight for new players.\n"
                        + "- Fixed bug which allowed gold and silver coins to go into negative numbers.\n"
                        + "- Fixed several smaller synchronization issues.",
                    PublishedAt = Release101PublishedAt,
                    Type = WhatsNewType.Changelog,
                    CreatedAt = Release101PublishedAt,
                    UpdatedAt = Release101PublishedAt,
                    IsDeleted = false,
                },
                new WhatsNewItemEntity
                {
                    Id = "whatsnew-reward-sync-incident",
                    Title = "Lost rewards - resolved",
                    Body =
                        "We recently discovered a bug in our synchronization that could cause "
                        + "**earned EXP, gold, and silver to silently revert** after a sync. "
                        + "If you noticed your rewards disappearing, that was us - not you.\n\n"
                        + "**What we did:**\n\n"
                        + "- **Fixed the root cause** so no future rewards can be lost this way.\n"
                        + "- **Recalculated every player's balances** from our authoritative reward "
                        + "history. Your EXP, gold, and silver should now reflect everything you've "
                        + "earned since you started playing.\n"
                        + "- **Granted 150 gold to every player** as an apology for the inconvenience "
                        + "and the time you spent wondering where your rewards went.\n\n"
                        + "**One thing we couldn't fully restore:** if you changed your **username** "
                        + "at some point and it reverted, you'll need to set it again in settings - "
                        + "we don't keep a history of past usernames on the server.\n\n"
                        + "Real-life stats and identity skill allocations repair themselves automatically "
                        + "the next time your app syncs.\n\n"
                        + "Thanks for sticking with us through the rough edges - this kind of feedback is "
                        + "exactly what makes Scope better.",
                    PublishedAt = RewardSyncIncidentPublishedAt,
                    Type = WhatsNewType.Promo,
                    CreatedAt = RewardSyncIncidentPublishedAt,
                    UpdatedAt = RewardSyncIncidentPublishedAt,
                    IsDeleted = false,
                },
                new WhatsNewItemEntity
                {
                    Id = "whatsnew-release-1-0-2",
                    Title = "Version 1.0.2 - Battle System Improvements",
                    Body =
                        "This update brings major battle system improvements and bug fixes.\n\n"
                        + "- Added **Auto-Battle mode**: You can now let your habit soldiers decide the best course of action without your input. Thanks to TheXsarix pl for this idea.\n"
                        + "- Fixed: Physical and Magical Armor stats now consider armor de/buffs in the battle unit stats panel.\n"
                        + "- Added proper UI for the habit soldier battle phase.\n"
                        + "- Fixed: Enemy unit plays twice in a row on first turn.\n"
                        + "- Small UI fixes on the Homepage for better readability.\n"
                        + "- Fixed: Adventure Quests won't generate unfair 2 vs 3 fights anymore.\n"
                        + "- Added missing image for the Lich monster.\n"
                        + "- Made difficulty curve for adventure quests a bit smoother.",
                    PublishedAt = Release102PublishedAt,
                    Type = WhatsNewType.Changelog,
                    CreatedAt = Release102PublishedAt,
                    UpdatedAt = Release102PublishedAt,
                    IsDeleted = false,
                },
                new WhatsNewItemEntity
                {
                    Id = "whatsnew-release-1-0-3",
                    Title = "Version 1.0.3",
                    Body =
                        "This version focuses on fixing arena bugs, habit projection inconsistencies, inventory item duplications and more. Thanks for all your bug reports!\n\n"
                        + "- Arena-matchmaking logic was improved to prevent fighting the same oponent multiple times in a row.\n"
                        + "- Continue button on the Boss-Fight and PvP page now respects the bottom safe-area to make it more easily clickable.\n"
                        + "- Rewards for winning in arena were greatly increased.\n"
                        + "- Fixed habit icon selection bug which prevented selection of the habit icon on the first try.\n"
                        + "- Completely reworked habit completion projection system to show more accurate predictions. Big thanks to Azurine & Bestik for pointing out the inconsistencies in the predictions.\n"
                        + "- Fixed bug which prevented account reset/deletion when user had previously published a custom habit to the public habit library.\n"
                        + "- Improved account deletion/reset flow which previously caused issues when logged-in on multiple devices at the same time.\n"
                        + "- Fixed bug that did not actually grant you any arena ticket when you bought it and instead just took your money. Sorry for that. Thanks to noiskitrap & M.Lachky  for bug reports about this issue.\n"
                        + "- Balanced the PvP damage calculation to avoid one-shooting the oponent. (hopefully, some of you are a but broken)\n"
                        + "- Hopefully fixed the bug which causes item duplication when you equip the given item. Thanks to Anoxa for pointing it out.\n"
                        + "- Reworked UI for key recovery pages to make it more readable.\n"
                        + "- Published custom habits are now archived when author resets his account.",
                    PublishedAt = Release103PublishedAt,
                    Type = WhatsNewType.Changelog,
                    CreatedAt = Release103PublishedAt,
                    UpdatedAt = Release103PublishedAt,
                    IsDeleted = false,
                },
                new WhatsNewItemEntity
                {
                    Id = "whatsnew-release-1-0-4",
                    Title = "Version 1.0.4",
                    Body =
                        "This update brings a lot of bug fixes to make using the app a lot more consistent and stable. Thanks a lot for your bug reports and feedback!\n\n"
                        + "- Added habit timers for time-based habits. You can now start a count-down or a stopwatch to automatically track the time for your habit.\n"
                        + "- Added 1v1 mode for habit soldiers in countdown timer completions.\n"
                        + "- Increased duration of Shield Wall and Taunt spells.\n"
                        + "- PvP battles in Arena should now have improved matchmaking balance.\n"
                        + "- Fixed account reset detection when logged in on multiple devices.\n"
                        + "- Improved UI for encryption key recovery pages.\n"
                        + "- Sold items should not re-appear in inventory anymore, after manually triggering synchronization.\n"
                        + "- Improved sign-out UI flow to prevent rapid auto navigation back and forth.\n"
                        + "- Fixed late/early arrival of Quest complete notifications on Android.\n"
                        + "- Added more descriptive UI for authorization errors.\n"
                        + "- Fixed user avatar class reset issue, when logging in on second device.\n"
                        + "- Completely re-worked the UI for habit performance graphs.\n"
                        + "- Improved background data synchronization flow, to hopefully prevent system from getting stuck when coming back online after an offline session.\n"
                        + "- Past habit completion price will now scale with the player level to make it prevent exploiting this feature by high level players.\n"
                        + "- Fixed info-card completion status reset on each synchronization.\n"
                        + "- Increased number of available AI journal analysis from one to three runs a day.\n"
                        + "- Removed broken habit drag and drop ordering feature.\n"
                        + "- Fixed issue that prevented changing the habit unit on some existing habit.\n"
                        + "- Improved system for time period navigation to also consider summer time shifts.\n"
                        + "- Fixed habit completion progress calculation, when working with incompatible habit unit types. Big thanks to @Bestik for reporting this issue!",
                    PublishedAt = Release104PublishedAt,
                    Type = WhatsNewType.Changelog,
                    CreatedAt = Release104PublishedAt,
                    UpdatedAt = Release104PublishedAt,
                    IsDeleted = false,
                }
            );
    }
}
