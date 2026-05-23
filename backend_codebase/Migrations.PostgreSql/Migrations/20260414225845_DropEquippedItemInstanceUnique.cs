using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class DropEquippedItemInstanceUnique : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_EquippedItems_ItemInstanceId",
                table: "EquippedItems"
            );

            migrationBuilder.CreateIndex(
                name: "IX_EquippedItems_ItemInstanceId",
                table: "EquippedItems",
                column: "ItemInstanceId"
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_EquippedItems_ItemInstanceId",
                table: "EquippedItems"
            );

            migrationBuilder.CreateIndex(
                name: "IX_EquippedItems_ItemInstanceId",
                table: "EquippedItems",
                column: "ItemInstanceId",
                unique: true
            );
        }
    }
}
