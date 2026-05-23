using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class AddWhatsNewRelease103 : Migration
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
                    "whatsnew-release-1-0-3",
                    "This version focuses on fixing arena bugs, habit projection inconsistencies, inventory item duplications and more. Thanks for all your bug reports!\n\n- Arena-matchmaking logic was improved to prevent fighting the same oponent multiple times in a row.\n- Continue button on the Boss-Fight and PvP page now respects the bottom safe-area to make it more easily clickable.\n- Rewards for winning in arena were greatly increased.\n- Fixed habit icon selection bug which prevented selection of the habit icon on the first try.\n- Completely reworked habit completion projection system to show more accurate predictions. Big thanks to Azurine & Bestik for pointing out the inconsistencies in the predictions.\n- Fixed bug which prevented account reset/deletion when user had previously published a custom habit to the public habit library.\n- Improved account deletion/reset flow which previously caused issues when logged-in on multiple devices at the same time.\n- Fixed bug that did not actually grant you any arena ticket when you bought it and instead just took your money. Sorry for that. Thanks to noiskitrap & M.Lachky  for bug reports about this issue.\n- Balanced the PvP damage calculation to avoid one-shooting the oponent. (hopefully, some of you are a but broken)\n- Hopefully fixed the bug which causes item duplication when you equip the given item. Thanks to Anoxa for pointing it out.\n- Reworked UI for key recovery pages to make it more readable.\n- Published custom habits are now archived when author resets his account.",
                    new DateTime(2026, 4, 20, 12, 0, 0, 0, DateTimeKind.Utc),
                    false,
                    new DateTime(2026, 4, 20, 12, 0, 0, 0, DateTimeKind.Utc),
                    "Version 1.0.3",
                    1,
                    new DateTime(2026, 4, 20, 12, 0, 0, 0, DateTimeKind.Utc),
                }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DeleteData(
                table: "WhatsNewItems",
                keyColumn: "Id",
                keyValue: "whatsnew-release-1-0-3"
            );
        }
    }
}
