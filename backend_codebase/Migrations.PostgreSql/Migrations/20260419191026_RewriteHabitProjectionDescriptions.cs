using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class RewriteHabitProjectionDescriptions : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent routine. Falling asleep is easier and your sleep quality has noticeably improved.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Rigid routine. The structure is good, but social flexibility shouldn't be sacrificed entirely.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent routine. Sleep quality is hit or miss.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent routine is established. Deep, restorative sleep has become reliable.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Rigid routine sustained. Excellent sleep hygiene, but check it isn't isolating you from spontaneous experiences.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent routine has continued. Sleep debt accumulates and shows up in mood and focus.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Binges are becoming routine. Pattern is forming and may start to affect weight and mood.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent binges. Significant impact on weight, blood sugar, and emotional well-being.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only rare slips. You're maintaining a healthy relationship with food.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Binges as a long-running pattern. Cumulative impact on metabolic health and self-perception.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent binges sustained. Real risk to metabolic health, mental health, and quality of life - please consider professional support.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. Strong relationship with food and emotional regulation.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A concerning frequency. The pattern is forming and emotional regulation is slipping.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent destructive outbursts. This is hurting you, your environment, and the people around you.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Rare slips. You're maintaining real control over the impulse.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Concerning frequency has continued. Regular outbursts erode trust in relationships and stay etched in memory.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent outbursts have become routine. Serious damage to relationships, possessions, and self-image - please consider professional support.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Rare slips have stayed rare. Strong evidence that you can manage the impulse.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Comparison is becoming routine. Self-esteem and motivation are being chipped away.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Constant comparison. Significant impact on self-worth, mood, and life satisfaction.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only rare slips. You're staying grounded in your own reality.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Comparison as a long-running pattern. Distorted view of normal life and persistent low-grade dissatisfaction.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Constant comparison sustained. Profound impact on identity, ambition, and capacity for joy in your own life.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. Strong sense of self anchored outside the feed.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent home cooking. Better nutrition and meaningful savings on food costs.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Cooking nearly every meal. Great for control over nutrition, but watch that prep time isn't crowding out other priorities.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Cooking only occasionally. You're still relying heavily on takeout or pre-made meals.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Home cooking is established. Lasting improvements to nutrition, finances, and your relationship with food.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Cooking nearly every meal sustained. You've mastered your kitchen - make sure social eating and convenience still have a place.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional cooking has become the pattern. Diet quality and food spending haven't really shifted.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Deep work is part of who you are. You've developed expertise most people never reach.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sustained relentless intensity. If you've managed it without burnout, you're in the top fraction of your field.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic focus as an entrenched pattern. Roughly equivalent to only a fraction of the concentrated effort it could have been.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent deep work. Roughly where meaningful career progress starts to compound.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense, near-relentless focus. Impressive output, but watch for cognitive burnout and neglecting other areas of life.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only sporadic focus sessions. Concentrated time barely registers in your output yet.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Deep work has become a real practice. This compounds into skills and output that set you apart.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sustained near-relentless intensity. Exceptional productivity, but sustainable only if you're managing recovery seriously.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic deep work has continued. Only marginal impact on your career trajectory.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Doomscrolling is becoming routine. Attention span and mood are taking a hit.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive doomscrolling. Mental clarity, sleep, and emotional baseline are visibly suffering.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only a few slips. You're building real awareness around the impulse.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Doomscrolling has become routine. The cumulative effect on attention and worldview is real.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive doomscrolling sustained. Profound impact on attention, mood, and how you perceive the world.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. Strong awareness and self-control around the urge.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive drinking is becoming routine. Sleep quality, mood, and recovery are being affected.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent heavy drinking. Significant impact on sleep, liver health, and mental clarity.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only rare drinks. You're maintaining a healthy relationship with alcohol.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive drinking has continued. Tolerance has built and the effects are showing in mood and energy.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent heavy drinking sustained. Real damage to liver, brain, and relationships accumulating.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Drinks have stayed rare. Strong control and clarity around alcohol.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive drinking as a long-running pattern. Significant impact on long-term health and personal growth.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent heavy drinking sustained. Serious risk of dependence and lasting health damage - please consider professional support.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Drinks have stayed rare. Excellent management of a culturally normalized substance.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent hydration. You'll notice better energy, clearer skin, and fewer headaches.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive intake. Can dilute electrolytes - more isn't always better.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent hydration. You're often running mildly dehydrated without noticing.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent hydration is established. Lasting benefits to energy, skin, and overall well-being.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive intake sustained. Persistent electrolyte imbalance is a real concern.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent hydration has continued. The cumulative cost shows up as fatigue and poor concentration.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular practice. Your default mode network starts reactivating and restlessness noticeably decreases.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Long stretches of intentional boredom. Beneficial up to a point, with diminishing returns past a comfortable daily window.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few scattered sessions. Your brain barely registers the change - boredom tolerance needs consistency to build.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily practice is established. Boredom feels genuinely comfortable and your creativity and focus have measurably improved.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Extended daily sessions sustained. The time may be better spent on meditation or creative pursuits at this point.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional practice has continued. Some benefit, but the skill atrophies quickly without regular use.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily boredom practice is part of who you are. Sitting with nothing feels natural and your relationship with stimulation has fundamentally changed.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Extended sessions sustained. Consider transitioning to meditation or creative practices that build on the stillness you've mastered.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic practice has become the pattern. You understand the concept but haven't built lasting boredom tolerance.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Gambling is becoming routine. Pattern is forming and financial impact may start to show.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent gambling. Significant financial impact and likely emotional toll.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only rare bets. You're maintaining real control around the urge.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Gambling has continued. Real financial drain accumulating, alongside emotional strain.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent gambling sustained. Serious financial damage and signs of dependency forming.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Bets have stayed rare. Strong control and clear-eyed view of the odds.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Gambling as a long-running pattern. Substantial cumulative losses and likely impact on relationships.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent gambling sustained. Severe financial and personal consequences - please consider professional support for problem gambling.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Bets have stayed rare. Excellent management of a notoriously addictive activity.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent training. The sweet spot for most programs.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Training without rest. Without proper recovery, you're breaking muscle down faster than it rebuilds.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only an occasional session. You're building the habit but not enough stimulus for real progress.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Training is consistent. Visible muscle development and significantly increased strength.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily training sustained. High risk of overuse injuries and central nervous system fatigue.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Irregular training has continued. Some strength gains, but progress is slow.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent training is established. You've built a foundation most people never achieve.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Overtraining has become routine. Your joints and recovery capacity are paying the price.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional gym visits have become the pattern. Minimal lasting change.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent practice. Roughly the threshold where research starts to show measurable changes in stress response.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense practice. Beneficial if you enjoy it, but most benefits plateau well below this level for most people.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few scattered sessions. The habit hasn't taken root yet, and the benefits are hard to notice.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily meditation is established. Noticeable improvements in emotional regulation and focus.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Extensive practice sustained. Diminishing returns unless you're doing specific advanced techniques.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic practice has continued. Some benefit, but consistency is where the real changes happen.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily practice is part of your routine. Structural brain changes in areas linked to attention and emotional control.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy practice has become routine. The time investment may be better distributed across other well-being habits.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional meditation has become the pattern. You understand the concept but haven't built the neural pathways.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent practice is part of who you are. You're genuinely skilled and can play confidently in front of others.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense practice sustained. You've invested serious time, approaching advanced/professional skill.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Casual practice as a long-running pattern. Player level at best.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent practice. You're past the initial awkwardness and starting to hear real progress.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense practice. Solid dedication - watch for tension-related strain in your hands.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic practice. Not enough repetition to build muscle memory.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent practice is established. You can comfortably play multiple songs and are developing your own style.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense practice sustained - semi-serious musician territory. Make sure practice stays fun.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent practice has continued. You can play a few things but progress has been slow.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive sessions are becoming routine. Time is being redirected from goals and relationships.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive gaming. Significant impact on sleep, productivity, and real-life connection.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only a few sessions. Gaming is staying recreational.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive gaming has become routine. Significant time redirected from growth areas.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive gaming sustained. Serious life consequences - career, relationships, and health are paying the price.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive sessions have stayed rare. Gaming is staying balanced.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent practice combined with real projects - you're an experienced developer.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense practice sustained. If you started from zero, you're now around senior-level.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Casual practice as a long-running pattern. Hobbyist level at best.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent practice. You're starting to internalize patterns and write code faster.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense practice. Solid commitment - but make sure you're building things, not just grinding exercises.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic practice. You're dabbling but not building real fluency.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent practice is established. Roughly enough to be genuinely competent.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense practice sustained. Substantial progress - you've either pivoted careers or built serious side projects.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent practice has continued. You've learned some basics but aren't job-ready on this alone.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Procrastination has become routine. Important work keeps getting pushed back.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Constant avoidance. Your goals and obligations are visibly suffering.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only occasional slips. You're mostly keeping momentum on what matters.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Procrastination has become the default mode. Important work keeps slipping off your plate.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Constant avoidance sustained. Real consequences - career, relationships, and self-trust - are accumulating.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional slips have stayed rare. Productivity remains largely intact.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Procrastination as a long-running pattern. The cumulative cost shows up as stalled goals and missed opportunities.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Constant avoidance has become identity. Significant lost ground - consider what's underneath the avoidance.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. You've protected your momentum on what matters.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Reading is part of who you are. Your perspective on almost everything has fundamentally shifted.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy reading sustained. Impressive volume - make sure breadth matches depth.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic reading as a long-running pattern. Some growth, but inconsistent.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent reading. Real progress through your stack.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy reading. Great if you enjoy it, but make sure you're applying what you read.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic reading. Enough to start something, but rarely enough to finish.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent reading is established. You're building a serious knowledge base.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Nearly constant reading. Watch that you're not using it as procrastination from doing.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent reading has become the pattern. Better than most people, but below your potential.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Running is part of who you are. You've built a strong aerobic base that protects your heart health long-term.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sustained overtraining has become the norm. Cumulative joint stress and elevated cortisol are real risks.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic running as an entrenched pattern. Some health benefit, but far below your potential.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent running. Your resting heart rate is starting to drop.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Running almost daily with little recovery. Risk of shin splints, knee issues, and burnout.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic running. You're not building the aerobic base that comes with consistency.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistency is established. Noticeable improvements in endurance, body composition, and energy levels.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive volume sustained. Overtraining syndrome and joint wear become real concerns.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic running has continued. Fitness gains stay marginal without regularity.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Running has become routine. Significant cardiovascular improvement and likely visible body changes.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Near-daily running with little recovery. Unless you're training for ultras, this volume does more harm than good.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional running has become the pattern. You're maintaining a baseline but not progressing.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent saving is part of who you are. Significant compounding has worked in your favor.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Aggressive saving sustained. Large cushion built, but reflect on whether the present is being lived as fully as it could be.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic saving as a long-running pattern. Limited financial security built.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent saving. Even modest amounts start to add up.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Aggressive saving. Make sure you're not starving present quality of life for future security.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic saving. The financial cushion barely grows.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent saving is established. Whatever the amount, you've built a meaningful financial cushion.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Aggressive saving sustained. Significant cushion built, but check that life isn't being deferred indefinitely.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic saving has continued. The cushion stays thin.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Dedicated side-project work has compounded. You've likely built something meaningful or pivoted your career.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sustained relentless intensity. If it hasn't turned into something, reconsider the direction, not the effort.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic effort as a long-running pattern. Some learning, but nothing substantial to show.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent side-project work. Roughly enough to make meaningful progress.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense effort - essentially a part-time job on top of your full-time one. Watch for burnout.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic progress. Slow, but you're keeping the thread alive.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent side-project work is established. Roughly enough to ship something real or develop a marketable skill.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Full-throttle effort sustained - a serious commitment. Make sure your health and relationships aren't paying the price.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Dabbling has become the pattern. You haven't built real momentum.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular smoking is part of your routine. Profound damage to lung capacity, cardiovascular health, and life expectancy.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy smoking sustained over the long haul. Severe, likely irreversible damage - please consider quitting support urgently.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare across the long haul. Excellent control over a notoriously difficult addiction.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular smoking has continued. Lung function is already being affected.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy smoking. Significant short-term impact on breathing, fitness, and energy.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only rare slips. You're maintaining strong control around cravings.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular smoking sustained. Measurable damage to lungs and cardiovascular system has begun.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy smoking sustained. Substantial impact on cardiovascular health, fitness, and breathing.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. Strong evidence you can stay smoke-free.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular smoking as a long-running pattern. Significant damage to lungs and increased cancer risk accumulating.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy smoking sustained. Severe long-term health consequences - please consider quitting support.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. Excellent self-management of the addiction.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent study is part of who you are. You're fluent or near-fluent depending on the language's difficulty.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense study sustained. Full professional proficiency in most languages.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic study as a long-running pattern. Very basic proficiency at best.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent study. You're building a foundation of basic vocabulary and phrases.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense study. Strong commitment, with noticeable progress if you're using varied methods.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic study. Not enough repetition for your brain to retain much.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent study is established. Roughly enough to reach conversational level in many languages.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Intense study sustained. You're approaching intermediate-to-advanced territory.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent study has become the pattern. You know some phrases but can't hold a conversation.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent tracking. You're starting to see real patterns in your spending.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive tracking. Useful data, but watch for letting tracking replace actual financial planning.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic tracking. The picture of where your money goes stays fuzzy.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Consistent tracking is established. You have a clear picture of your financial habits and can make informed decisions.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive tracking sustained. The data is rich, but make sure analysis is leading to actual changes.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic tracking has continued. Hard to draw reliable conclusions from incomplete data.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular vaping has continued. Nicotine dependence is forming and lung irritation may be appearing.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy vaping. Significant nicotine dependence and respiratory effects already showing.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only rare slips. You're maintaining strong control around the urge.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular vaping as a long-running pattern. Established nicotine addiction with unclear long-term lung consequences.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy vaping sustained. Strong nicotine dependence and elevated respiratory risk - please consider quitting.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. Excellent management of a hard-to-resist habit.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Use is becoming routine. Pattern is forming and may start to affect mood and intimacy.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive use. Significant impact on dopamine sensitivity, sexual function, and real-world connection.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Only rare slips. You're maintaining real control around the urge.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Routine use has continued. Cumulative effects on attention, intimacy, and emotional baseline are showing.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive use sustained. Real changes to reward sensitivity and relationship satisfaction.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. Strong evidence of self-control and awareness.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Routine use as a long-running pattern. Affecting how you experience intimacy and reward.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Compulsive use has become identity. Profound impact on relationships, mental health, and sense of self - please consider professional support.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Slips have stayed rare. Excellent self-management of a difficult impulse.",
                    new DateTime(2026, 4, 19, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Every night this month. Your circadian rhythm is stabilizing and sleep quality is noticeably better.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "You can't really overdo a bedtime routine, but obsessing over perfect sleep can cause its own anxiety.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Following the routine a few times a week. Your sleep quality is still inconsistent.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of consistent sleep hygiene. Significantly improved recovery, mood, and cognitive performance.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Rigid routine. Some flexibility is healthy - a late night here and there won't undo your progress.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_bedtime_routine_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent routine. Sleep quality varies and you're not getting the compounding benefits.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Overeating multiple times a week. The physical and emotional cycle is establishing itself.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Near-daily bingeing. Digestive issues, weight gain, and emotional distress are compounding.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A couple of overeating episodes. You're maintaining good control overall.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular overeating for a year. Long-term metabolic and psychological impacts are building.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent bingeing for a year. Consider professional support - this affects your physical and mental health.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_binge_eat_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional bingeing over the year. Manageable, but worth addressing the triggers.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Multiple outbursts. This pattern affects how safe people feel around you.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent physical aggression. This is damaging your relationships and likely escalating.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "One incident this month. Rare, but worth examining what triggered it.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Monthly outbursts for a year. People are adjusting their behavior around you - not in a good way.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Near-daily aggression. Seek professional support - this pattern has serious consequences.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_break_things_in_anger_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few incidents over the year. Manageable, but each one leaves a mark on relationships.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Comparing multiple times a week. It's quietly eroding your self-confidence.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily comparison. Your self-worth is increasingly tied to how you stack up against strangers online.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few comparison spirals. You caught yourself and moved on.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of regular comparison. The cumulative effect on self-esteem and life satisfaction is significant.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily comparison for a year. Your perception of your own life is heavily distorted by others' curated content.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_compare_on_social_media_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional comparison over the year. Your sense of self remains stable.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Cooking daily. Your wallet and your body are both noticing the difference.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Cooking twice daily. Great for nutrition, but make sure it's not consuming all your free time.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few home-cooked meals. Most of your diet is still outsourced.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of daily cooking. Significant savings, better nutrition, and you've become genuinely competent in the kitchen.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Cooking every meal for a year. Impressive discipline - occasional eating out is fine and healthy socially.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_cook_at_home_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Cooking a few times a week on average. Some savings and health benefit.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "1,800 hours of deep work over five years. You've developed expertise most people never reach.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "4,500 hours. If you've managed this without burnout, you're in the top fraction of your field.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "300 hours over five years - equivalent to a few months of real focused effort.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "30 hours of deep work in a month. This is where meaningful career progress comes from.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "75 hours of deep work. Impressive output, but watch for cognitive burnout and neglecting other areas of life.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "About 5 hours of deep work this month. You're barely scratching the surface of what focused time can produce.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "360 hours of deep work. Over a year, this compounds into skills and output that set you apart.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "900 hours. Exceptional productivity, but sustainable only if you're managing recovery seriously.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_deep_work_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "60 hours of deep work across a year. Marginal impact on your career trajectory.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Doomscrolling every other day. It's eating into time you could use for things that actually matter.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily scrolling binges. Your attention span and focus are taking a real hit.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few slips this month. You're maintaining good control over your attention.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Doomscrolling every other day for a year. That's hundreds of hours lost to content you won't remember.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily scrolling for a year. The cumulative impact on focus, mood, and productivity is severe.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_doomscroll_social_media_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional slips over the year. You've kept social media in its place.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive drinking twice a week. Your sleep, energy, and recovery are all suffering.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy drinking most days. Liver stress, weight gain, and dependency risk are real.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Two instances of excess this month. You're keeping drinking mostly in check.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular excessive drinking for six months. Tolerance is building, which means you need more for the same effect.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of near-daily excess. Physical dependency may be forming. Consider seeking support.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of mostly moderate drinking. Good self-awareness.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of regular excess. Significant cumulative impact on liver, brain, and cardiovascular health.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of heavy drinking. Serious health risks and likely dependency. Professional help is recommended.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_alcohol_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional excess over a year. You've maintained a healthy relationship with alcohol.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "2 liters daily. Proper hydration - you'll notice better energy, clearer skin, and fewer headaches.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "5 liters daily. Excessive water intake can dilute electrolytes. More isn't always better.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "About a liter a day. Better than nothing, but your body needs more.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of proper hydration. Your body is functioning as it should.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Chronic over-hydration. Risk of electrolyte imbalance - scale back and add electrolytes if very active.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_drink_water_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sub-optimal hydration for six months. Low-grade fatigue and focus issues are likely.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "10 minutes daily for a month. Your default mode network starts reactivating and restlessness noticeably decreases.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "20 minutes daily. Beneficial but diminishing returns beyond 10 to 15 minutes for most people.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few scattered sessions. Your brain barely registers the change. Boredom tolerance needs consistency to build.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of daily practice. Boredom feels genuinely comfortable and your creativity and focus have measurably improved.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Extended daily sessions for six months. The time may be better spent on meditation or creative pursuits at this point.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional practice over six months. Some benefit but the skill atrophies quickly without regular use.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of daily boredom practice. Sitting with nothing feels natural and your relationship with stimulation has fundamentally changed.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of extended sessions. Consider transitioning to meditation or creative practices that build on the stillness you have mastered.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_embrace_boredom_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of sporadic practice. You understand the concept but have not built lasting boredom tolerance.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular gambling. Financial losses are accumulating and the habit is becoming compulsive.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Frequent gambling. Significant financial damage and growing dependency on the dopamine cycle.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A couple of bets this month. Manageable, but the hook is in.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular gambling for six months. Thousands lost, and chasing losses becomes harder to resist.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy gambling for six months. Severe financial damage. The psychological dependency is strong.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional gambling over six months. Financial impact is limited but the pattern is concerning.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of regular gambling. Substantial financial losses and likely hidden from people close to you.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of frequent gambling. Financial devastation and deep psychological dependency. Seek professional help.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gamble_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional gambling over a year. You've kept it contained, but vigilance is key.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Four sessions a week - the sweet spot for most training programs.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Training every day. Without proper rest, you're breaking muscle down faster than it rebuilds.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A couple of sessions per week. You're building the habit but not enough stimulus for real progress.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of consistent training. Visible muscle development and significantly increased strength.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of daily training. High risk of overuse injuries and central nervous system fatigue.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of irregular training. Some strength gains, but progress is slow.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A full year of consistent training. You've built a foundation most people never achieve.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of overtraining. Your joints and recovery capacity are paying the price.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_gym_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of occasional gym visits. Minimal lasting change.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "15 minutes daily for a month. Research shows measurable changes in stress response at this point.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "40 minutes daily. Beneficial if you enjoy it, but most benefits plateau around 20-30 minutes.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few sessions this month. The habit hasn't taken root yet, and the benefits are hard to notice.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of daily meditation. Noticeable improvements in emotional regulation and focus.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Extensive practice. Diminishing returns unless you're doing specific advanced techniques.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic practice over six months. Some benefit, but consistency is where the real changes happen.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of daily practice. Structural brain changes in areas linked to attention and emotional control.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of heavy practice. The time investment may be better distributed across other well-being habits.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_meditate_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of occasional meditation. You understand the concept but haven't built the neural pathways.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "900 hours. You're genuinely skilled and can play confidently in front of others.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "2,400 hours. You've invested serious time - approaching advanced/professional skill.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "300 hours over five years. Casual player level.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "15 hours. You're past the initial awkwardness and starting to hear real progress.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "40 hours. Solid dedication - watch for tension-related strain in your hands.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "5 hours this month. Not enough repetition to build muscle memory.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "180 hours. You can comfortably play multiple songs and are developing your own style.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "480 hours. Semi-serious musician territory. Make sure practice stays fun.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_musical_instrument_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "60 hours over a year. You can play a few things but progress has been slow.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive gaming multiple times a week. Other areas of life are starting to feel the squeeze.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Almost daily excessive sessions. Real-world goals are stalling while game stats climb.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few excessive sessions. You're keeping gaming in a healthy range.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Excessive gaming every 2-3 days for a year. Significant time redirected from growth areas.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Near-daily excess for a year. Your career, relationships, and health have likely suffered.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_play_games_excessively_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional excess over the year. Gaming remains a hobby, not a crutch.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "1,800 hours. Combined with real projects, you're an experienced developer.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "4,200 hours. If you started from zero, you're now a senior-level practitioner.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "600 hours over five years. Casual hobbyist level.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "30 hours of practice. You're starting to internalize patterns and write code faster.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "70 hours. Solid commitment, but make sure you're building things, not just grinding exercises.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "10 hours this month. You're dabbling but not building real fluency.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "360 hours. A year of consistent practice - enough to be genuinely competent.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "840 hours. Substantial. You've either pivoted careers or built serious side projects.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_practice_coding_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "120 hours over a year. You've learned some basics but aren't job-ready on this alone.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Procrastinating almost every other day. The backlog is building and stress is compounding.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Nearly daily avoidance. Stress, missed deadlines, and eroded self-trust are piling up.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Minimal procrastination this month. You're handling discomfort and getting things done.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Half a year of regular procrastination. It's becoming your default response to anything hard.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of chronic avoidance. Career and personal goals are seriously stalling.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of mostly following through. Your reliability is becoming a competitive advantage.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of moderate procrastination. Opportunities are slipping past.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A full year of daily avoidance. Significant impact on your career trajectory and self-confidence.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_procrastinate_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of strong follow-through. This discipline separates you from most people.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "900 hours - over 100 books. Your perspective on almost everything has fundamentally shifted.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "2,400 hours. Impressive volume. Make sure breadth matches depth.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "300 hours of reading over five years. Some growth, but inconsistent.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "15 hours - roughly 2 books per month depending on length.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "40 hours of reading. Great if you enjoy it, but make sure you're applying what you read.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "About 5 hours of reading. You might finish one book this month.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "180 hours - roughly 24 books a year. You're building a serious knowledge base.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "480 hours. You're reading constantly. Watch that you're not using reading as procrastination from doing.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_read_a_book_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "60 hours - maybe 6-8 books this year. Better than most people, but below your potential.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Five years of consistent running. You've built a strong aerobic base that protects your heart health long-term.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Five years of overtraining. Cumulative joint stress and elevated cortisol are real risks.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Five years of light running. Some health benefit, but far below your potential.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Solid month of regular running. Your resting heart rate is starting to drop.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Running almost daily without rest days. Risk of shin splints, knee issues, and burnout.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few runs is better than none, but you're not building the aerobic base that comes with consistency.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Half a year of consistent running. Noticeable improvements in endurance, body composition, and energy levels.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of excessive volume. Overtraining syndrome and joint wear become real concerns.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic running over six months - fitness gains are minimal without regularity.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A full year of regular running. Significant cardiovascular improvement and likely visible body changes.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of near-daily running. Unless you're training for ultras, this volume does more harm than good.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_run_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of occasional runs. You're maintaining a baseline but not progressing.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Five years of weekly saving. Combined with compound interest, this is life-changing money.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Five years of aggressive saving. You've built serious financial security.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Sporadic saving over five years. Some buffer, but below your potential.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Saving every week. The amount compounds and the discipline carries over to other financial decisions.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Saving twice weekly. Great if sustainable, but make sure you're not under-funding day-to-day needs.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Saved twice this month. The habit hasn't taken hold yet.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "52 weeks of consistent saving. Whatever the amount, you've built a meaningful financial cushion.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Aggressive saving. Solid progress, but ensure you're still investing in experiences and quality of life.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_save_money_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Saved roughly every other week. Some buffer built up, but not enough for real security.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "900 hours of side project work. You've likely built something meaningful or pivoted your career.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "2,400 hours. If this hasn't turned into something, reconsider the direction, not the effort.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "300 hours over five years. Some learning, but nothing substantial to show.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "15 hours on your side project. Enough to make meaningful progress each month.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "40 hours. Essentially a part-time job on top of your full-time one. Watch for burnout.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "About 5 hours this month. Progress is slow but you're keeping the thread alive.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "180 hours - that's enough to ship something real or develop a marketable skill.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "480 hours. A serious commitment. Make sure your health and relationships aren't paying the price.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_side_project_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "60 hours over a year. You've dabbled but haven't built real momentum.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Five years of daily smoking. Serious risk of COPD, heart disease, and cancer.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Five years of heavy smoking. Your body is paying a steep price. Seek medical support to quit.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Five years of occasional smoking. You've dodged the worst, but the damage still accumulates.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "About one a day. Nicotine dependency is establishing itself.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Half a pack daily. Lung function is already declining.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A few cigarettes this month. If you can keep it here, you can quit entirely.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily smoking for six months. Cardiovascular and respiratory impacts are measurable.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy smoking for six months. Serious health damage is accumulating.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of occasional smoking. The dependency risk is real - quit before it solidifies.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of daily smoking. Significant cardiovascular, respiratory, and cancer risk increase.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Heavy smoking for a year. Substantial health damage. Quitting now still reverses a lot - don't wait.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_smoke_cigarette_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional smoking over a year. You're playing with fire - literally. Every year makes quitting harder.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_five_years_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "600 hours. You're fluent or near-fluent depending on the language's difficulty.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_five_years_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "1,500 hours. Full professional proficiency in most languages.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_five_years_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "120 hours over five years. Very basic proficiency at best.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "10 hours of study. You're building a foundation of basic vocabulary and phrases.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "25 hours. Strong commitment - noticeable progress if you're using varied methods.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "2 hours this month. Not enough repetition for your brain to retain much.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "120 hours - enough to reach conversational level in many languages.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "300 hours. You're approaching intermediate-to-advanced territory.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_study_language_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "24 hours over a year. You know some phrases but can't hold a conversation.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Every day this month. You now have a complete view of where your money goes.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Logging twice daily. The data is great, but once daily is sufficient.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Tracking sporadically. You're getting snapshots but missing the full picture.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of daily tracking. You've identified your major spending leaks and can budget accurately.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Meticulous tracking. Consider simplifying - automation can handle some of this.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_track_expenses_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Inconsistent tracking. Enough to spot some patterns but not to build a reliable budget.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular vaping. Dependency is forming and you're reaching for it out of habit, not choice.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily vaping. Full nicotine dependency. Quitting becomes harder each month.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional vaping. Nicotine hasn't fully hooked you yet - this is the easiest time to stop.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular vaping for a year. Nicotine has reshaped your brain's reward system.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily vaping for a year. Respiratory and cardiovascular effects are accumulating.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_vape_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Occasional use over a year. The dependency risk has been real this whole time.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_month_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Several times a week. Dopamine desensitization is starting to affect motivation and arousal.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_month_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily consumption. Significant impact on real-world intimacy and motivation.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_month_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Minimal engagement. You're maintaining healthy self-control.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_six_months_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Regular use for six months. Escalation patterns and relationship impacts become harder to reverse.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_six_months_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily use for six months. Neurological patterns are deeply established. Consider professional support.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_six_months_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Six months of restraint. Your dopamine sensitivity and focus are recovering.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_year_ideal",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of regular use. The cumulative effect on dopamine, relationships, and self-image is significant.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_year_overkill",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "Daily use for a year. Deep impact on brain chemistry, intimacy, and overall well-being.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );

            migrationBuilder.UpdateData(
                table: "HabitCompletionProjections",
                keyColumn: "Id",
                keyValue: "projection_watch_pornography_year_weak",
                columns: new[] { "ProjectionDescription", "UpdatedAt" },
                values: new object[]
                {
                    "A year of minimal engagement. Measurable improvements in focus, motivation, and relationship quality.",
                    new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                }
            );
        }
    }
}
