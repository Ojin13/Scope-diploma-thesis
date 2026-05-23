using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class AddLedgerDedupColumns : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "IdempotencyKey",
                table: "SilverLedgerEntries",
                type: "text",
                nullable: true
            );

            migrationBuilder.AddColumn<string>(
                name: "IdempotencyKey",
                table: "GoldLedgerEntries",
                type: "text",
                nullable: true
            );

            migrationBuilder.AddColumn<string>(
                name: "IdempotencyKey",
                table: "ExpLedgerEntries",
                type: "text",
                nullable: true
            );

            migrationBuilder.CreateIndex(
                name: "IX_SilverLedgerEntries_UserId_IdempotencyKey",
                table: "SilverLedgerEntries",
                columns: new[] { "UserId", "IdempotencyKey" }
            );

            migrationBuilder.CreateIndex(
                name: "IX_GoldLedgerEntries_UserId_IdempotencyKey",
                table: "GoldLedgerEntries",
                columns: new[] { "UserId", "IdempotencyKey" }
            );

            migrationBuilder.CreateIndex(
                name: "IX_ExpLedgerEntries_UserId_IdempotencyKey",
                table: "ExpLedgerEntries",
                columns: new[] { "UserId", "IdempotencyKey" }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_SilverLedgerEntries_UserId_IdempotencyKey",
                table: "SilverLedgerEntries"
            );

            migrationBuilder.DropIndex(
                name: "IX_GoldLedgerEntries_UserId_IdempotencyKey",
                table: "GoldLedgerEntries"
            );

            migrationBuilder.DropIndex(
                name: "IX_ExpLedgerEntries_UserId_IdempotencyKey",
                table: "ExpLedgerEntries"
            );

            migrationBuilder.DropColumn(name: "IdempotencyKey", table: "SilverLedgerEntries");

            migrationBuilder.DropColumn(name: "IdempotencyKey", table: "GoldLedgerEntries");

            migrationBuilder.DropColumn(name: "IdempotencyKey", table: "ExpLedgerEntries");
        }
    }
}
