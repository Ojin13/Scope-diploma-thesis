using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class AddRewardSyncIncidentWhatsNew : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.InsertData(
                table: "WhatsNewItems",
                columns: new[]
                {
                    "Id",
                    "Body",
                    "CreatedAt",
                    "IsDeleted",
                    "PublishedAt",
                    "Title",
                    "Type",
                    "UpdatedAt",
                },
                values: new object[]
                {
                    "whatsnew-reward-sync-incident",
                    "We recently discovered a bug in our synchronization that could cause **earned EXP, gold, and silver to silently revert** after a sync. If you noticed your rewards disappearing, that was us - not you.\n\n**What we did:**\n\n- **Fixed the root cause** so no future rewards can be lost this way.\n- **Recalculated every player's balances** from our authoritative reward history. Your EXP, gold, and silver should now reflect everything you've earned since you started playing.\n- **Granted 150 gold to every player** as an apology for the inconvenience and the time you spent wondering where your rewards went.\n\n**One thing we couldn't fully restore:** if you changed your **username** at some point and it reverted, you'll need to set it again in settings - we don't keep a history of past usernames on the server.\n\nReal-life stats and identity skill allocations repair themselves automatically the next time your app syncs.\n\nThanks for sticking with us through the rough edges - this kind of feedback is exactly what makes Scope better.",
                    new DateTime(2026, 4, 17, 12, 0, 0, 0, DateTimeKind.Utc),
                    false,
                    new DateTime(2026, 4, 17, 12, 0, 0, 0, DateTimeKind.Utc),
                    "Lost rewards - resolved",
                    0,
                    new DateTime(2026, 4, 17, 12, 0, 0, 0, DateTimeKind.Utc),
                }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DeleteData(
                table: "WhatsNewItems",
                keyColumn: "Id",
                keyValue: "whatsnew-reward-sync-incident"
            );
        }
    }
}
