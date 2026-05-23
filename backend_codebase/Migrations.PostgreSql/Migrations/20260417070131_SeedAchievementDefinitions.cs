using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

#pragma warning disable CA1814 // Prefer jagged arrays over multidimensional

namespace Migrations.PostgreSql.Migrations
{
    /// <inheritdoc />
    public partial class SeedAchievementDefinitions : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.InsertData(
                table: "AchievementDefinitions",
                columns: new[]
                {
                    "Id",
                    "Category",
                    "CreatedAt",
                    "Description",
                    "ExpReward",
                    "GoldReward",
                    "GroupId",
                    "GroupOrder",
                    "ImagePath",
                    "IsDeleted",
                    "IsSecret",
                    "Name",
                    "UpdatedAt",
                },
                values: new object[,]
                {
                    {
                        "all_demon_categories",
                        2,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Have at least one bad habit from every demon category.",
                        60,
                        35,
                        null,
                        0,
                        "assets/achievements/all_demon_categories.png",
                        false,
                        false,
                        "Seven Deadly Sins",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "all_equipment_slots",
                        10,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Equip an item in every equipment slot.",
                        60,
                        35,
                        null,
                        0,
                        "assets/achievements/all_equipment_slots.png",
                        false,
                        true,
                        "Now the fun begins",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "all_habit_categories",
                        2,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Have at least one habit from every category.",
                        60,
                        35,
                        null,
                        0,
                        "assets/achievements/all_habit_categories.png",
                        false,
                        false,
                        "Well Rounded",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "arena_champion_100",
                        5,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Win 100 arena fights.",
                        500,
                        150,
                        "arena_champion",
                        2,
                        "assets/achievements/arena_champion_100.png",
                        false,
                        false,
                        "Arena Champion (100)",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "arena_champion_50",
                        5,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Win 50 arena fights.",
                        300,
                        100,
                        "arena_champion",
                        1,
                        "assets/achievements/arena_champion_50.png",
                        false,
                        false,
                        "Arena Champion (50)",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "comeback_kid",
                        4,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Win a soldier battle with your last surviving companion below 10% HP.",
                        300,
                        100,
                        null,
                        0,
                        "assets/achievements/comeback_kid.png",
                        false,
                        true,
                        "Indomitable Spirit",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "dear_diary_100",
                        8,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Write 100 journal entries.",
                        200,
                        75,
                        "dear_diary",
                        2,
                        "assets/achievements/dear_diary_100.png",
                        false,
                        false,
                        "Dear Diary (100)",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "dear_diary_30",
                        8,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Write 30 journal entries.",
                        100,
                        50,
                        "dear_diary",
                        1,
                        "assets/achievements/dear_diary_30.png",
                        false,
                        false,
                        "Dear Diary (30)",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "decade_goal",
                        3,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Create a custom goal with a deadline over 10 years in the future.",
                        30,
                        25,
                        null,
                        0,
                        "assets/achievements/decade_goal.png",
                        false,
                        true,
                        "Visionary",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "demon_slayer",
                        2,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Reduce HP of a bad habit demon to 0.",
                        60,
                        35,
                        null,
                        0,
                        "assets/achievements/demon_slayer.png",
                        false,
                        false,
                        "Demon Slayer",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "full_epic_loadout",
                        10,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Equip an epic item in all 8 equipment slots.",
                        250,
                        100,
                        null,
                        0,
                        "assets/achievements/full_epic_loadout.png",
                        false,
                        false,
                        "Epic Arsenal",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "full_legendary_loadout",
                        10,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Equip a legendary item in all 8 equipment slots.",
                        500,
                        200,
                        null,
                        0,
                        "assets/achievements/full_legendary_loadout.png",
                        false,
                        false,
                        "Legendary Armory",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "full_rare_loadout",
                        10,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Equip a rare item in all 8 equipment slots.",
                        100,
                        50,
                        null,
                        0,
                        "assets/achievements/full_rare_loadout.png",
                        false,
                        false,
                        "Rarity Collector",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "habit_streak_100",
                        2,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete a habit 100 times in a row.",
                        400,
                        100,
                        "habit_streak",
                        4,
                        "assets/achievements/habit_streak_100.png",
                        false,
                        false,
                        "Centurion",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "habit_streak_14",
                        2,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete a habit 14 times in a row.",
                        30,
                        25,
                        "habit_streak",
                        2,
                        "assets/achievements/habit_streak_14.png",
                        false,
                        false,
                        "Double Trouble",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "habit_streak_31",
                        2,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete a habit 31 times in a row.",
                        200,
                        75,
                        "habit_streak",
                        3,
                        "assets/achievements/habit_streak_31.png",
                        false,
                        false,
                        "Monthly Mastery",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "habit_streak_365",
                        2,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete a habit 365 times in a row.",
                        1000,
                        200,
                        "habit_streak",
                        5,
                        "assets/achievements/habit_streak_365.png",
                        false,
                        false,
                        "Unstoppable",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "habit_streak_7",
                        2,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete a habit 7 times in a row.",
                        25,
                        12,
                        "habit_streak",
                        1,
                        "assets/achievements/habit_streak_7.png",
                        false,
                        false,
                        "Week Warrior",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "humanitys_strongest",
                        4,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "A habit companion kills an enemy in a single attack.",
                        60,
                        35,
                        null,
                        0,
                        "assets/achievements/humanitys_strongest.png",
                        false,
                        false,
                        "Humanity's Strongest Soldier",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "max_all_stats",
                        0,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Max out all 7 real-life stats simultaneously.",
                        250,
                        100,
                        null,
                        0,
                        "assets/achievements/max_all_stats.png",
                        false,
                        false,
                        "Jack of All Trades",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "nuke",
                        4,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "A habit companion kills all enemies with a single attack.",
                        500,
                        150,
                        null,
                        0,
                        "assets/achievements/nuke.png",
                        false,
                        true,
                        "Nuke",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "quest_addict_100",
                        7,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete 100 quests.",
                        400,
                        100,
                        "quest_addict",
                        2,
                        "assets/achievements/quest_addict_100.png",
                        false,
                        false,
                        "Quest Addict (100)",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "quest_addict_50",
                        7,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete 50 quests.",
                        250,
                        75,
                        "quest_addict",
                        1,
                        "assets/achievements/quest_addict_50.png",
                        false,
                        false,
                        "Quest Addict (50)",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "taskmaster",
                        1,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete 100 tasks.",
                        200,
                        75,
                        "taskmaster",
                        1,
                        "assets/achievements/taskmaster.png",
                        false,
                        false,
                        "Taskmaster",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "taskmaster_1000",
                        1,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Complete 1,000 tasks.",
                        500,
                        200,
                        "taskmaster",
                        2,
                        "assets/achievements/taskmaster_1000.png",
                        false,
                        false,
                        "Taskmaster Supreme",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "underdog",
                        5,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Defeat an arena opponent 5 or more levels higher than you.",
                        200,
                        75,
                        null,
                        0,
                        "assets/achievements/underdog.png",
                        false,
                        true,
                        "Underdog",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                    {
                        "zero_all_stats",
                        0,
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                        "Have all 7 real-life stats drop to 0 simultaneously.",
                        250,
                        50,
                        null,
                        0,
                        "assets/achievements/zero_all_stats.png",
                        false,
                        true,
                        "Rock Bottom",
                        new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc),
                    },
                }
            );
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "all_demon_categories"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "all_equipment_slots"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "all_habit_categories"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "arena_champion_100"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "arena_champion_50"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "comeback_kid"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "dear_diary_100"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "dear_diary_30"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "decade_goal"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "demon_slayer"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "full_epic_loadout"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "full_legendary_loadout"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "full_rare_loadout"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "habit_streak_100"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "habit_streak_14"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "habit_streak_31"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "habit_streak_365"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "habit_streak_7"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "humanitys_strongest"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "max_all_stats"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "nuke"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "quest_addict_100"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "quest_addict_50"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "taskmaster"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "taskmaster_1000"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "underdog"
            );

            migrationBuilder.DeleteData(
                table: "AchievementDefinitions",
                keyColumn: "Id",
                keyValue: "zero_all_stats"
            );
        }
    }
}
