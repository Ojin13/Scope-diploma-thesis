using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class WhatsNewRelease104 : Migration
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
                    "whatsnew-release-1-0-4",
                    "This update brings a lot of bug fixes to make using the app a lot more consistent and stable. Thanks a lot for your bug reports and feedback!\n\n- Added habit timers for time-based habits. You can now start a count-down or a stopwatch to automatically track the time for your habit.\n- Added 1v1 mode for habit soldiers in countdown timer completions.\n- Increased duration of Shield Wall and Taunt spells.\n- PvP battles in Arena should now have improved matchmaking balance.\n- Fixed account reset detection when logged in on multiple devices.\n- Improved UI for encryption key recovery pages.\n- Sold items should not re-appear in inventory anymore, after manually triggering synchronization.\n- Improved sign-out UI flow to prevent rapid auto navigation back and forth.\n- Fixed late/early arrival of Quest complete notifications on Android.\n- Added more descriptive UI for authorization errors.\n- Fixed user avatar class reset issue, when logging in on second device.\n- Completely re-worked the UI for habit performance graphs.\n- Improved background data synchronization flow, to hopefully prevent system from getting stuck when coming back online after an offline session.\n- Past habit completion price will now scale with the player level to make it prevent exploiting this feature by high level players.\n- Fixed info-card completion status reset on each synchronization.\n- Increased number of available AI journal analysis from one to three runs a day.\n- Removed broken habit drag and drop ordering feature.\n- Fixed issue that prevented changing the habit unit on some existing habit.\n- Improved system for time period navigation to also consider summer time shifts.\n- Fixed habit completion progress calculation, when working with incompatible habit unit types. Big thanks to @Bestik for reporting this issue!",
                    new DateTime(2026, 4, 25, 12, 0, 0, 0, DateTimeKind.Utc),
                    false,
                    new DateTime(2026, 4, 25, 12, 0, 0, 0, DateTimeKind.Utc),
                    "Version 1.0.4",
                    1,
                    new DateTime(2026, 4, 25, 12, 0, 0, 0, DateTimeKind.Utc),
                }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DeleteData(
                table: "WhatsNewItems",
                keyColumn: "Id",
                keyValue: "whatsnew-release-1-0-4"
            );
        }
    }
}
