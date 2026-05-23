using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class AddWhatsNewRelease102 : Migration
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
                    "whatsnew-release-1-0-2",
                    "This update brings major battle system improvements and bug fixes.\n\n- Added **Auto-Battle mode**: You can now let your habit soldiers decide the best course of action without your input. Thanks to TheXsarix pl for this idea.\n- Fixed: Physical and Magical Armor stats now consider armor de/buffs in the battle unit stats panel.\n- Added proper UI for the habit soldier battle phase.\n- Fixed: Enemy unit plays twice in a row on first turn.\n- Small UI fixes on the Homepage for better readability.\n- Fixed: Adventure Quests won't generate unfair 2 vs 3 fights anymore.\n- Added missing image for the Lich monster.\n- Made difficulty curve for adventure quests a bit smoother.",
                    new DateTime(2026, 4, 18, 12, 0, 0, 0, DateTimeKind.Utc),
                    false,
                    new DateTime(2026, 4, 18, 12, 0, 0, 0, DateTimeKind.Utc),
                    "Version 1.0.2 - Battle System Improvements",
                    1,
                    new DateTime(2026, 4, 18, 12, 0, 0, 0, DateTimeKind.Utc),
                }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DeleteData(
                table: "WhatsNewItems",
                keyColumn: "Id",
                keyValue: "whatsnew-release-1-0-2"
            );
        }
    }
}
