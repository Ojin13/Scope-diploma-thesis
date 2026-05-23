using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class ClearUserIdOnTemplateHabitData : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            // Repair rows contaminated by a prior SyncController bug that stamped the
            // current user's id onto template HabitIntervals/HabitUnits pushed back from
            // clients after a publish. Template rows are shared (referenced by
            // PremadeHabits) and must have UserId = NULL, otherwise account reset
            // deletes them and violates the PremadeHabits FK.
            migrationBuilder.Sql(
                @"UPDATE ""HabitIntervals"" SET ""UserId"" = NULL WHERE ""IsTemplate"" = TRUE AND ""UserId"" IS NOT NULL;"
            );
            migrationBuilder.Sql(
                @"UPDATE ""HabitUnits"" SET ""UserId"" = NULL WHERE ""IsTemplate"" = TRUE AND ""UserId"" IS NOT NULL;"
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            // Data repair is not reversible - the original (incorrect) UserId values
            // are not recoverable and would reintroduce the FK-violating state.
        }
    }
}
