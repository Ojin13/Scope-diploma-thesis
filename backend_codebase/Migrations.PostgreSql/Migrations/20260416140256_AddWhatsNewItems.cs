using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

#pragma warning disable CA1814 // Prefer jagged arrays over multidimensional

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class AddWhatsNewItems : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "WhatsNewItems",
                columns: table => new
                {
                    Id = table.Column<string>(type: "text", nullable: false),
                    Title = table.Column<string>(
                        type: "character varying(256)",
                        maxLength: 256,
                        nullable: false
                    ),
                    Body = table.Column<string>(type: "text", nullable: false),
                    PublishedAt = table.Column<DateTime>(
                        type: "timestamp with time zone",
                        nullable: false
                    ),
                    Type = table.Column<int>(type: "integer", nullable: false),
                    CreatedAt = table.Column<DateTime>(
                        type: "timestamp with time zone",
                        nullable: false
                    ),
                    UpdatedAt = table.Column<DateTime>(
                        type: "timestamp with time zone",
                        nullable: false
                    ),
                    IsDeleted = table.Column<bool>(type: "boolean", nullable: false),
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_WhatsNewItems", x => x.Id);
                }
            );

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
                values: new object[,]
                {
                    {
                        "whatsnew-discord-invite",
                        "Want to stay up to date with the latest news, feature drops, and roadmap updates?\n\nJoin our **Discord server** to connect with other players, share feedback, and help us shape the future of Scope!\n\n[Join the Discord](https://discord.gg/wqpGZMrwMF)",
                        new DateTime(2026, 4, 16, 14, 0, 0, 0, DateTimeKind.Utc),
                        false,
                        new DateTime(2026, 4, 16, 14, 0, 0, 0, DateTimeKind.Utc),
                        "Join our Discord community",
                        0,
                        new DateTime(2026, 4, 16, 14, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "whatsnew-release-1-0-0",
                        "We're excited to roll out the **initial release** of Scope.\n\nThis is an **alpha build** - you will likely run into bugs or rough edges as you explore the app. Please be patient while we smooth things out.\n\nIf you hit something broken or behaving unexpectedly, please send us a report through the **bug report form** on the homepage. Every report helps us ship a more stable experience for everyone.\n\nWe'd also love to hear your ideas for **features you'd like to see added or changed** - your feedback shapes where Scope goes next. Drop your thoughts through the bug report form as well, or share them with us in our Discord community.\n\nThanks for being one of our earliest adventurers!",
                        new DateTime(2026, 4, 16, 10, 0, 0, 0, DateTimeKind.Utc),
                        false,
                        new DateTime(2026, 4, 16, 10, 0, 0, 0, DateTimeKind.Utc),
                        "Welcome to Scope v1.0.0!",
                        1,
                        new DateTime(2026, 4, 16, 10, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "whatsnew-release-1-0-1",
                        "Our first round of fixes and improvements is here. Thanks to everyone who sent us reports - please keep them coming!\n\n- Fixed free Quest Pass bug created by exploiting give-up feature. Credits: Martin Lachky\n- Added possibility to expand preview of sub-goals on the premade journey detail page.\n- Improved indication of required fields on the new custom habit page.\n- Fixed missing default values on the new custom habit page.\n- Decreased dodge change of flying monsters.\n- Taunt skill now also moves the knight to the front position. Credits: noiskitrap\n- Fixed arena matchmaking logic to prevent unbalanced fights.\n- Lowered Arena Ticket and Quest retry cost by 25%.\n- Added missing Stone Golem image.\n- Fixed delete account flow that was causing weird redirects to sync page.\n- Improved UX of the habit companion card to make it more readable.\n- Added checklist banner highlight for new players.\n- Fixed bug which allowed gold and silver coins to go into negative numbers.\n- Fixed several smaller synchronization issues.",
                        new DateTime(2026, 4, 16, 16, 0, 0, 0, DateTimeKind.Utc),
                        false,
                        new DateTime(2026, 4, 16, 16, 0, 0, 0, DateTimeKind.Utc),
                        "Version 1.0.1",
                        1,
                        new DateTime(2026, 4, 16, 16, 0, 0, 0, DateTimeKind.Utc),
                    },
                }
            );

            migrationBuilder.CreateIndex(
                name: "IX_WhatsNewItems_IsDeleted_PublishedAt",
                table: "WhatsNewItems",
                columns: new[] { "IsDeleted", "PublishedAt" }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(name: "WhatsNewItems");
        }
    }
}
