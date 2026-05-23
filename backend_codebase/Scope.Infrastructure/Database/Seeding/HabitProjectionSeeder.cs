using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Database.Seeding;

public static class HabitProjectionSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    // Bump this when the projection text changes so existing clients
    // pull the new strings on next sync. FindUpdatedSinceAsync compares
    // it against the client lastSyncTime.
    private static readonly DateTime UpdatedTs = new DateTime(
        2026,
        4,
        20,
        23,
        59,
        0,
        DateTimeKind.Utc
    );

    public static void SeedHabitProjections(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<HabitCompletionProjectionEntity>()
            .HasData(
                // Go for a run (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 5,
                    ProjectionDescription =
                        "Sporadic running. You're not building the aerobic base that comes with consistency.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 12,
                    ProjectionDescription =
                        "Consistent running. Your resting heart rate is starting to drop.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 24,
                    ProjectionDescription =
                        "Running almost daily with little recovery. Risk of shin splints, knee issues, and burnout.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Sporadic running has continued. Fitness gains stay marginal without regularity.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 78,
                    ProjectionDescription =
                        "Consistency is established. Noticeable improvements in endurance, body composition, and energy levels.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 150,
                    ProjectionDescription =
                        "Excessive volume sustained. Overtraining syndrome and joint wear become real concerns.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Occasional running has become the pattern. You're maintaining a baseline but not progressing.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 156,
                    ProjectionDescription =
                        "Running has become routine. Significant cardiovascular improvement and likely visible body changes.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Near-daily running with little recovery. Unless you're training for ultras, this volume does more harm than good.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Sporadic running as an entrenched pattern. Some health benefit, but far below your potential.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 780,
                    ProjectionDescription =
                        "Running is part of who you are. You've built a strong aerobic base that protects your heart health long-term.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_run_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_run",
                    ProjectionValue = 1500,
                    ProjectionDescription =
                        "Sustained overtraining has become the norm. Cumulative joint stress and elevated cortisol are real risks.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Go to the gym (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 7,
                    ProjectionDescription =
                        "Only an occasional session. You're building the habit but not enough stimulus for real progress.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 16,
                    ProjectionDescription =
                        "Consistent training. The sweet spot for most programs.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 28,
                    ProjectionDescription =
                        "Training without rest. Without proper recovery, you're breaking muscle down faster than it rebuilds.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 42,
                    ProjectionDescription =
                        "Irregular training has continued. Some strength gains, but progress is slow.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 104,
                    ProjectionDescription =
                        "Training is consistent. Visible muscle development and significantly increased strength.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 168,
                    ProjectionDescription =
                        "Daily training sustained. High risk of overuse injuries and central nervous system fatigue.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 80,
                    ProjectionDescription =
                        "Occasional gym visits have become the pattern. Minimal lasting change.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 208,
                    ProjectionDescription =
                        "Consistent training is established. You've built a foundation most people never achieve.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gym_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gym",
                    ProjectionValue = 340,
                    ProjectionDescription =
                        "Overtraining has become routine. Your joints and recovery capacity are paying the price.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Do a deep work session (unit_minute)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Only sporadic focus sessions. Concentrated time barely registers in your output yet.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 1800,
                    ProjectionDescription =
                        "Consistent deep work. Roughly where meaningful career progress starts to compound.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 4500,
                    ProjectionDescription =
                        "Intense, near-relentless focus. Impressive output, but watch for cognitive burnout and neglecting other areas of life.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 3600,
                    ProjectionDescription =
                        "Sporadic deep work has continued. Only marginal impact on your career trajectory.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 21600,
                    ProjectionDescription =
                        "Deep work has become a real practice. This compounds into skills and output that set you apart.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 54000,
                    ProjectionDescription =
                        "Sustained near-relentless intensity. Exceptional productivity, but sustainable only if you're managing recovery seriously.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 18000,
                    ProjectionDescription =
                        "Sporadic focus as an entrenched pattern. Roughly equivalent to only a fraction of the concentrated effort it could have been.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 108000,
                    ProjectionDescription =
                        "Deep work is part of who you are. You've developed expertise most people never reach.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_deep_work_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_deep_work",
                    ProjectionValue = 270000,
                    ProjectionDescription =
                        "Sustained relentless intensity. If you've managed it without burnout, you're in the top fraction of your field.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                // Work on your side project (unit_minute)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Sporadic progress. Slow, but you're keeping the thread alive.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 900,
                    ProjectionDescription =
                        "Consistent side-project work. Roughly enough to make meaningful progress.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 2400,
                    ProjectionDescription =
                        "Intense effort - essentially a part-time job on top of your full-time one. Watch for burnout.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 3600,
                    ProjectionDescription =
                        "Dabbling has become the pattern. You haven't built real momentum.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 10800,
                    ProjectionDescription =
                        "Consistent side-project work is established. Roughly enough to ship something real or develop a marketable skill.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 28800,
                    ProjectionDescription =
                        "Full-throttle effort sustained - a serious commitment. Make sure your health and relationships aren't paying the price.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 18000,
                    ProjectionDescription =
                        "Sporadic effort as a long-running pattern. Some learning, but nothing substantial to show.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 54000,
                    ProjectionDescription =
                        "Dedicated side-project work has compounded. You've likely built something meaningful or pivoted your career.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_side_project_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_side_project",
                    ProjectionValue = 144000,
                    ProjectionDescription =
                        "Sustained relentless intensity. If it hasn't turned into something, reconsider the direction, not the effort.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                // Meditate (unit_minute)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "A few scattered sessions. The habit hasn't taken root yet, and the benefits are hard to notice.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 450,
                    ProjectionDescription =
                        "Consistent practice. Roughly the threshold where research starts to show measurable changes in stress response.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 1200,
                    ProjectionDescription =
                        "Intense practice. Beneficial if you enjoy it, but most benefits plateau well below this level for most people.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 360,
                    ProjectionDescription =
                        "Sporadic practice has continued. Some benefit, but consistency is where the real changes happen.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 2700,
                    ProjectionDescription =
                        "Daily meditation is established. Noticeable improvements in emotional regulation and focus.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 7200,
                    ProjectionDescription =
                        "Extensive practice sustained. Diminishing returns unless you're doing specific advanced techniques.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 720,
                    ProjectionDescription =
                        "Occasional meditation has become the pattern. You understand the concept but haven't built the neural pathways.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 5400,
                    ProjectionDescription =
                        "Daily practice is part of your routine. Structural brain changes in areas linked to attention and emotional control.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_meditate_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_meditate",
                    ProjectionValue = 14400,
                    ProjectionDescription =
                        "Heavy practice has become routine. The time investment may be better distributed across other well-being habits.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                // Embrace boredom (unit_minute) - goal-specific: Dopamine Detox
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 40,
                    ProjectionDescription =
                        "A few scattered sessions. Your brain barely registers the change - boredom tolerance needs consistency to build.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Regular practice. Your default mode network starts reactivating and restlessness noticeably decreases.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 600,
                    ProjectionDescription =
                        "Long stretches of intentional boredom. Beneficial up to a point, with diminishing returns past a comfortable daily window.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 240,
                    ProjectionDescription =
                        "Occasional practice has continued. Some benefit, but the skill atrophies quickly without regular use.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 1800,
                    ProjectionDescription =
                        "Daily practice is established. Boredom feels genuinely comfortable and your creativity and focus have measurably improved.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 3600,
                    ProjectionDescription =
                        "Extended daily sessions sustained. The time may be better spent on meditation or creative pursuits at this point.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 480,
                    ProjectionDescription =
                        "Sporadic practice has become the pattern. You understand the concept but haven't built lasting boredom tolerance.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 3600,
                    ProjectionDescription =
                        "Daily boredom practice is part of who you are. Sitting with nothing feels natural and your relationship with stimulation has fundamentally changed.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_embrace_boredom_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_embrace_boredom",
                    ProjectionValue = 7200,
                    ProjectionDescription =
                        "Extended sessions sustained. Consider transitioning to meditation or creative practices that build on the stillness you've mastered.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                // Read a book (unit_minute)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Sporadic reading. Enough to start something, but rarely enough to finish.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 900,
                    ProjectionDescription = "Consistent reading. Real progress through your stack.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 2400,
                    ProjectionDescription =
                        "Heavy reading. Great if you enjoy it, but make sure you're applying what you read.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 3600,
                    ProjectionDescription =
                        "Inconsistent reading has become the pattern. Better than most people, but below your potential.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 10800,
                    ProjectionDescription =
                        "Consistent reading is established. You're building a serious knowledge base.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 28800,
                    ProjectionDescription =
                        "Nearly constant reading. Watch that you're not using it as procrastination from doing.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 18000,
                    ProjectionDescription =
                        "Sporadic reading as a long-running pattern. Some growth, but inconsistent.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 54000,
                    ProjectionDescription =
                        "Reading is part of who you are. Your perspective on almost everything has fundamentally shifted.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_read_a_book_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_read_a_book",
                    ProjectionValue = 144000,
                    ProjectionDescription =
                        "Heavy reading sustained. Impressive volume - make sure breadth matches depth.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                // Practice coding (unit_minute)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 600,
                    ProjectionDescription =
                        "Sporadic practice. You're dabbling but not building real fluency.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 1800,
                    ProjectionDescription =
                        "Consistent practice. You're starting to internalize patterns and write code faster.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 4200,
                    ProjectionDescription =
                        "Intense practice. Solid commitment - but make sure you're building things, not just grinding exercises.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 7200,
                    ProjectionDescription =
                        "Inconsistent practice has continued. You've learned some basics but aren't job-ready on this alone.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 21600,
                    ProjectionDescription =
                        "Consistent practice is established. Roughly enough to be genuinely competent.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 50400,
                    ProjectionDescription =
                        "Intense practice sustained. Substantial progress - you've either pivoted careers or built serious side projects.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 36000,
                    ProjectionDescription =
                        "Casual practice as a long-running pattern. Hobbyist level at best.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 108000,
                    ProjectionDescription =
                        "Consistent practice combined with real projects - you're an experienced developer.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_practice_coding_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_practice_coding",
                    ProjectionValue = 252000,
                    ProjectionDescription =
                        "Intense practice sustained. If you started from zero, you're now around senior-level.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                // Study a new language (unit_minute)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 120,
                    ProjectionDescription =
                        "Sporadic study. Not enough repetition for your brain to retain much.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 600,
                    ProjectionDescription =
                        "Consistent study. You're building a foundation of basic vocabulary and phrases.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 1500,
                    ProjectionDescription =
                        "Intense study. Strong commitment, with noticeable progress if you're using varied methods.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 1440,
                    ProjectionDescription =
                        "Inconsistent study has become the pattern. You know some phrases but can't hold a conversation.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 7200,
                    ProjectionDescription =
                        "Consistent study is established. Roughly enough to reach conversational level in many languages.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 18000,
                    ProjectionDescription =
                        "Intense study sustained. You're approaching intermediate-to-advanced territory.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 7200,
                    ProjectionDescription =
                        "Sporadic study as a long-running pattern. Very basic proficiency at best.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 36000,
                    ProjectionDescription =
                        "Consistent study is part of who you are. You're fluent or near-fluent depending on the language's difficulty.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_study_language_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_study_language",
                    ProjectionValue = 90000,
                    ProjectionDescription =
                        "Intense study sustained. Full professional proficiency in most languages.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                // Practice a musical instrument (unit_minute)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Sporadic practice. Not enough repetition to build muscle memory.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 900,
                    ProjectionDescription =
                        "Consistent practice. You're past the initial awkwardness and starting to hear real progress.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 2400,
                    ProjectionDescription =
                        "Intense practice. Solid dedication - watch for tension-related strain in your hands.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 3600,
                    ProjectionDescription =
                        "Inconsistent practice has continued. You can play a few things but progress has been slow.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 10800,
                    ProjectionDescription =
                        "Consistent practice is established. You can comfortably play multiple songs and are developing your own style.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 28800,
                    ProjectionDescription =
                        "Intense practice sustained - semi-serious musician territory. Make sure practice stays fun.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 18000,
                    ProjectionDescription =
                        "Casual practice as a long-running pattern. Player level at best.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 54000,
                    ProjectionDescription =
                        "Consistent practice is part of who you are. You're genuinely skilled and can play confidently in front of others.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_minute",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_musical_instrument_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_musical_instrument",
                    ProjectionValue = 144000,
                    ProjectionDescription =
                        "Intense practice sustained. You've invested serious time, approaching advanced/professional skill.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_minute",
                },
                // Track your expenses (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_track_expenses_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_track_expenses",
                    ProjectionValue = 10,
                    ProjectionDescription =
                        "Sporadic tracking. The picture of where your money goes stays fuzzy.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_track_expenses_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_track_expenses",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Consistent tracking. You're starting to see real patterns in your spending.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_track_expenses_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_track_expenses",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Compulsive tracking. Useful data, but watch for letting tracking replace actual financial planning.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_track_expenses_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_track_expenses",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Sporadic tracking has continued. Hard to draw reliable conclusions from incomplete data.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_track_expenses_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_track_expenses",
                    ProjectionValue = 180,
                    ProjectionDescription =
                        "Consistent tracking is established. You have a clear picture of your financial habits and can make informed decisions.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_track_expenses_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_track_expenses",
                    ProjectionValue = 360,
                    ProjectionDescription =
                        "Compulsive tracking sustained. The data is rich, but make sure analysis is leading to actual changes.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Save a fixed amount (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 2,
                    ProjectionDescription = "Sporadic saving. The financial cushion barely grows.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 4,
                    ProjectionDescription =
                        "Consistent saving. Even modest amounts start to add up.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 8,
                    ProjectionDescription =
                        "Aggressive saving. Make sure you're not starving present quality of life for future security.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 20,
                    ProjectionDescription =
                        "Sporadic saving has continued. The cushion stays thin.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 52,
                    ProjectionDescription =
                        "Consistent saving is established. Whatever the amount, you've built a meaningful financial cushion.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 104,
                    ProjectionDescription =
                        "Aggressive saving sustained. Significant cushion built, but check that life isn't being deferred indefinitely.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 100,
                    ProjectionDescription =
                        "Sporadic saving as a long-running pattern. Limited financial security built.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 260,
                    ProjectionDescription =
                        "Consistent saving is part of who you are. Significant compounding has worked in your favor.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_save_money_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_save_money",
                    ProjectionValue = 520,
                    ProjectionDescription =
                        "Aggressive saving sustained. Large cushion built, but reflect on whether the present is being lived as fully as it could be.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Cook a meal at home (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_cook_at_home_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_cook_at_home",
                    ProjectionValue = 10,
                    ProjectionDescription =
                        "Cooking only occasionally. You're still relying heavily on takeout or pre-made meals.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_cook_at_home_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_cook_at_home",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Consistent home cooking. Better nutrition and meaningful savings on food costs.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_cook_at_home_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_cook_at_home",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Cooking nearly every meal. Great for control over nutrition, but watch that prep time isn't crowding out other priorities.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_cook_at_home_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_cook_at_home",
                    ProjectionValue = 120,
                    ProjectionDescription =
                        "Occasional cooking has become the pattern. Diet quality and food spending haven't really shifted.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_cook_at_home_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_cook_at_home",
                    ProjectionValue = 365,
                    ProjectionDescription =
                        "Home cooking is established. Lasting improvements to nutrition, finances, and your relationship with food.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_cook_at_home_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_cook_at_home",
                    ProjectionValue = 730,
                    ProjectionDescription =
                        "Cooking nearly every meal sustained. You've mastered your kitchen - make sure social eating and convenience still have a place.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Drink enough water (unit_liter)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_water_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_water",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Inconsistent hydration. You're often running mildly dehydrated without noticing.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_liter",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_water_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_water",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Consistent hydration. You'll notice better energy, clearer skin, and fewer headaches.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_liter",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_water_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_water",
                    ProjectionValue = 150,
                    ProjectionDescription =
                        "Excessive intake. Can dilute electrolytes - more isn't always better.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_liter",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_water_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_water",
                    ProjectionValue = 180,
                    ProjectionDescription =
                        "Inconsistent hydration has continued. The cumulative cost shows up as fatigue and poor concentration.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_liter",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_water_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_water",
                    ProjectionValue = 360,
                    ProjectionDescription =
                        "Consistent hydration is established. Lasting benefits to energy, skin, and overall well-being.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_liter",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_water_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_water",
                    ProjectionValue = 900,
                    ProjectionDescription =
                        "Excessive intake sustained. Persistent electrolyte imbalance is a real concern.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_liter",
                },
                // Follow a bedtime routine (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_bedtime_routine_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_bedtime_routine",
                    ProjectionValue = 12,
                    ProjectionDescription = "Inconsistent routine. Sleep quality is hit or miss.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_bedtime_routine_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_bedtime_routine",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Consistent routine. Falling asleep is easier and your sleep quality has noticeably improved.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_bedtime_routine_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_bedtime_routine",
                    ProjectionValue = 45,
                    ProjectionDescription =
                        "Rigid routine. The structure is good, but social flexibility shouldn't be sacrificed entirely.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_bedtime_routine_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_bedtime_routine",
                    ProjectionValue = 72,
                    ProjectionDescription =
                        "Inconsistent routine has continued. Sleep debt accumulates and shows up in mood and focus.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_bedtime_routine_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_bedtime_routine",
                    ProjectionValue = 180,
                    ProjectionDescription =
                        "Consistent routine is established. Deep, restorative sleep has become reliable.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_bedtime_routine_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_bedtime_routine",
                    ProjectionValue = 270,
                    ProjectionDescription =
                        "Rigid routine sustained. Excellent sleep hygiene, but check it isn't isolating you from spontaneous experiences.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // BAD HABITS

                // Break or slam things in anger (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_break_things_in_anger_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_break_things_in_anger",
                    ProjectionValue = 1,
                    ProjectionDescription =
                        "Rare slips. You're maintaining real control over the impulse.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_break_things_in_anger_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_break_things_in_anger",
                    ProjectionValue = 5,
                    ProjectionDescription =
                        "A concerning frequency. The pattern is forming and emotional regulation is slipping.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_break_things_in_anger_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_break_things_in_anger",
                    ProjectionValue = 15,
                    ProjectionDescription =
                        "Frequent destructive outbursts. This is hurting you, your environment, and the people around you.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_break_things_in_anger_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_break_things_in_anger",
                    ProjectionValue = 6,
                    ProjectionDescription =
                        "Rare slips have stayed rare. Strong evidence that you can manage the impulse.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_break_things_in_anger_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_break_things_in_anger",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Concerning frequency has continued. Regular outbursts erode trust in relationships and stay etched in memory.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_break_things_in_anger_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_break_things_in_anger",
                    ProjectionValue = 180,
                    ProjectionDescription =
                        "Frequent outbursts have become routine. Serious damage to relationships, possessions, and self-image - please consider professional support.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Procrastinate on important tasks (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 3,
                    ProjectionDescription =
                        "Only occasional slips. You're mostly keeping momentum on what matters.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 12,
                    ProjectionDescription =
                        "Procrastination has become routine. Important work keeps getting pushed back.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 25,
                    ProjectionDescription =
                        "Constant avoidance. Your goals and obligations are visibly suffering.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 18,
                    ProjectionDescription =
                        "Occasional slips have stayed rare. Productivity remains largely intact.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 72,
                    ProjectionDescription =
                        "Procrastination has become the default mode. Important work keeps slipping off your plate.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 150,
                    ProjectionDescription =
                        "Constant avoidance sustained. Real consequences - career, relationships, and self-trust - are accumulating.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 36,
                    ProjectionDescription =
                        "Slips have stayed rare. You've protected your momentum on what matters.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 144,
                    ProjectionDescription =
                        "Procrastination as a long-running pattern. The cumulative cost shows up as stalled goals and missed opportunities.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_procrastinate_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_procrastinate",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Constant avoidance has become identity. Significant lost ground - consider what's underneath the avoidance.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Doomscroll social media (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_doomscroll_social_media_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_doomscroll_social_media",
                    ProjectionValue = 4,
                    ProjectionDescription =
                        "Only a few slips. You're building real awareness around the impulse.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_doomscroll_social_media_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_doomscroll_social_media",
                    ProjectionValue = 15,
                    ProjectionDescription =
                        "Doomscrolling is becoming routine. Attention span and mood are taking a hit.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_doomscroll_social_media_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_doomscroll_social_media",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Compulsive doomscrolling. Mental clarity, sleep, and emotional baseline are visibly suffering.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_doomscroll_social_media_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_doomscroll_social_media",
                    ProjectionValue = 48,
                    ProjectionDescription =
                        "Slips have stayed rare. Strong awareness and self-control around the urge.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_doomscroll_social_media_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_doomscroll_social_media",
                    ProjectionValue = 180,
                    ProjectionDescription =
                        "Doomscrolling has become routine. The cumulative effect on attention and worldview is real.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_doomscroll_social_media_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_doomscroll_social_media",
                    ProjectionValue = 365,
                    ProjectionDescription =
                        "Compulsive doomscrolling sustained. Profound impact on attention, mood, and how you perceive the world.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Play games excessively (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_play_games_excessively_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_play_games_excessively",
                    ProjectionValue = 3,
                    ProjectionDescription = "Only a few sessions. Gaming is staying recreational.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_play_games_excessively_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_play_games_excessively",
                    ProjectionValue = 12,
                    ProjectionDescription =
                        "Excessive sessions are becoming routine. Time is being redirected from goals and relationships.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_play_games_excessively_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_play_games_excessively",
                    ProjectionValue = 28,
                    ProjectionDescription =
                        "Compulsive gaming. Significant impact on sleep, productivity, and real-life connection.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_play_games_excessively_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_play_games_excessively",
                    ProjectionValue = 36,
                    ProjectionDescription =
                        "Excessive sessions have stayed rare. Gaming is staying balanced.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_play_games_excessively_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_play_games_excessively",
                    ProjectionValue = 144,
                    ProjectionDescription =
                        "Excessive gaming has become routine. Significant time redirected from growth areas.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_play_games_excessively_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_play_games_excessively",
                    ProjectionValue = 336,
                    ProjectionDescription =
                        "Compulsive gaming sustained. Serious life consequences - career, relationships, and health are paying the price.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Watch pornography (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 2,
                    ProjectionDescription =
                        "Only rare slips. You're maintaining real control around the urge.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 10,
                    ProjectionDescription =
                        "Use is becoming routine. Pattern is forming and may start to affect mood and intimacy.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Compulsive use. Significant impact on dopamine sensitivity, sexual function, and real-world connection.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 12,
                    ProjectionDescription =
                        "Slips have stayed rare. Strong evidence of self-control and awareness.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Routine use has continued. Cumulative effects on attention, intimacy, and emotional baseline are showing.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 180,
                    ProjectionDescription =
                        "Compulsive use sustained. Real changes to reward sensitivity and relationship satisfaction.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 24,
                    ProjectionDescription =
                        "Slips have stayed rare. Excellent self-management of a difficult impulse.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 120,
                    ProjectionDescription =
                        "Routine use as a long-running pattern. Affecting how you experience intimacy and reward.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_watch_pornography_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_watch_pornography",
                    ProjectionValue = 365,
                    ProjectionDescription =
                        "Compulsive use has become identity. Profound impact on relationships, mental health, and sense of self - please consider professional support.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Smoke a cigarette (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 5,
                    ProjectionDescription =
                        "Only rare slips. You're maintaining strong control around cravings.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Regular smoking has continued. Lung function is already being affected.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 150,
                    ProjectionDescription =
                        "Heavy smoking. Significant short-term impact on breathing, fitness, and energy.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Slips have stayed rare. Strong evidence you can stay smoke-free.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 180,
                    ProjectionDescription =
                        "Regular smoking sustained. Measurable damage to lungs and cardiovascular system has begun.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 900,
                    ProjectionDescription =
                        "Heavy smoking sustained. Substantial impact on cardiovascular health, fitness, and breathing.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Slips have stayed rare. Excellent self-management of the addiction.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 365,
                    ProjectionDescription =
                        "Regular smoking as a long-running pattern. Significant damage to lungs and increased cancer risk accumulating.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 1800,
                    ProjectionDescription =
                        "Heavy smoking sustained. Severe long-term health consequences - please consider quitting support.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_five_years_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Slips have stayed rare across the long haul. Excellent control over a notoriously difficult addiction.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_five_years_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 1825,
                    ProjectionDescription =
                        "Regular smoking is part of your routine. Profound damage to lung capacity, cardiovascular health, and life expectancy.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_smoke_cigarette_five_years_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_smoke_cigarette",
                    ProjectionValue = 9000,
                    ProjectionDescription =
                        "Heavy smoking sustained over the long haul. Severe, likely irreversible damage - please consider quitting support urgently.",
                    TimePeriod = ProjectionTimePeriod.FiveYears,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Vape (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_vape_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_vape",
                    ProjectionValue = 5,
                    ProjectionDescription =
                        "Only rare slips. You're maintaining strong control around the urge.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_vape_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_vape",
                    ProjectionValue = 20,
                    ProjectionDescription =
                        "Regular vaping has continued. Nicotine dependence is forming and lung irritation may be appearing.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_vape_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_vape",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Heavy vaping. Significant nicotine dependence and respiratory effects already showing.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_vape_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_vape",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Slips have stayed rare. Excellent management of a hard-to-resist habit.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_vape_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_vape",
                    ProjectionValue = 240,
                    ProjectionDescription =
                        "Regular vaping as a long-running pattern. Established nicotine addiction with unclear long-term lung consequences.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_vape_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_vape",
                    ProjectionValue = 365,
                    ProjectionDescription =
                        "Heavy vaping sustained. Strong nicotine dependence and elevated respiratory risk - please consider quitting.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Binge eat or overeat (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_binge_eat_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_binge_eat",
                    ProjectionValue = 2,
                    ProjectionDescription =
                        "Only rare slips. You're maintaining a healthy relationship with food.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_binge_eat_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_binge_eat",
                    ProjectionValue = 10,
                    ProjectionDescription =
                        "Binges are becoming routine. Pattern is forming and may start to affect weight and mood.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_binge_eat_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_binge_eat",
                    ProjectionValue = 25,
                    ProjectionDescription =
                        "Frequent binges. Significant impact on weight, blood sugar, and emotional well-being.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_binge_eat_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_binge_eat",
                    ProjectionValue = 24,
                    ProjectionDescription =
                        "Slips have stayed rare. Strong relationship with food and emotional regulation.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_binge_eat_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_binge_eat",
                    ProjectionValue = 120,
                    ProjectionDescription =
                        "Binges as a long-running pattern. Cumulative impact on metabolic health and self-perception.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_binge_eat_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_binge_eat",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Frequent binges sustained. Real risk to metabolic health, mental health, and quality of life - please consider professional support.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Drink alcohol excessively (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 2,
                    ProjectionDescription =
                        "Only rare drinks. You're maintaining a healthy relationship with alcohol.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 8,
                    ProjectionDescription =
                        "Excessive drinking is becoming routine. Sleep quality, mood, and recovery are being affected.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 20,
                    ProjectionDescription =
                        "Frequent heavy drinking. Significant impact on sleep, liver health, and mental clarity.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 12,
                    ProjectionDescription =
                        "Drinks have stayed rare. Strong control and clarity around alcohol.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 48,
                    ProjectionDescription =
                        "Excessive drinking has continued. Tolerance has built and the effects are showing in mood and energy.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 120,
                    ProjectionDescription =
                        "Frequent heavy drinking sustained. Real damage to liver, brain, and relationships accumulating.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 24,
                    ProjectionDescription =
                        "Drinks have stayed rare. Excellent management of a culturally normalized substance.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 96,
                    ProjectionDescription =
                        "Excessive drinking as a long-running pattern. Significant impact on long-term health and personal growth.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_drink_alcohol_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_drink_alcohol",
                    ProjectionValue = 240,
                    ProjectionDescription =
                        "Frequent heavy drinking sustained. Serious risk of dependence and lasting health damage - please consider professional support.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Compare yourself on social media (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_compare_on_social_media_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_compare_on_social_media",
                    ProjectionValue = 3,
                    ProjectionDescription =
                        "Only rare slips. You're staying grounded in your own reality.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_compare_on_social_media_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_compare_on_social_media",
                    ProjectionValue = 12,
                    ProjectionDescription =
                        "Comparison is becoming routine. Self-esteem and motivation are being chipped away.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_compare_on_social_media_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_compare_on_social_media",
                    ProjectionValue = 30,
                    ProjectionDescription =
                        "Constant comparison. Significant impact on self-worth, mood, and life satisfaction.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_compare_on_social_media_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_compare_on_social_media",
                    ProjectionValue = 36,
                    ProjectionDescription =
                        "Slips have stayed rare. Strong sense of self anchored outside the feed.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_compare_on_social_media_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_compare_on_social_media",
                    ProjectionValue = 144,
                    ProjectionDescription =
                        "Comparison as a long-running pattern. Distorted view of normal life and persistent low-grade dissatisfaction.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_compare_on_social_media_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_compare_on_social_media",
                    ProjectionValue = 365,
                    ProjectionDescription =
                        "Constant comparison sustained. Profound impact on identity, ambition, and capacity for joy in your own life.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                // Gamble (unit_times)
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_month_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 2,
                    ProjectionDescription =
                        "Only rare bets. You're maintaining real control around the urge.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_month_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 10,
                    ProjectionDescription =
                        "Gambling is becoming routine. Pattern is forming and financial impact may start to show.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_month_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 25,
                    ProjectionDescription =
                        "Frequent gambling. Significant financial impact and likely emotional toll.",
                    TimePeriod = ProjectionTimePeriod.Month,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_six_months_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 12,
                    ProjectionDescription =
                        "Bets have stayed rare. Strong control and clear-eyed view of the odds.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_six_months_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 60,
                    ProjectionDescription =
                        "Gambling has continued. Real financial drain accumulating, alongside emotional strain.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_six_months_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 150,
                    ProjectionDescription =
                        "Frequent gambling sustained. Serious financial damage and signs of dependency forming.",
                    TimePeriod = ProjectionTimePeriod.SixMonths,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_year_weak",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 24,
                    ProjectionDescription =
                        "Bets have stayed rare. Excellent management of a notoriously addictive activity.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Weak,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_year_ideal",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 120,
                    ProjectionDescription =
                        "Gambling as a long-running pattern. Substantial cumulative losses and likely impact on relationships.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Ideal,
                    UnitId = "unit_times",
                },
                new HabitCompletionProjectionEntity
                {
                    Id = "projection_gamble_year_overkill",
                    CreatedAt = Ts,
                    UpdatedAt = UpdatedTs,
                    IsDeleted = false,
                    PremadeHabitId = "premade_habit_gamble",
                    ProjectionValue = 300,
                    ProjectionDescription =
                        "Frequent gambling sustained. Severe financial and personal consequences - please consider professional support for problem gambling.",
                    TimePeriod = ProjectionTimePeriod.Year,
                    Variant = ProjectionVariant.Overkill,
                    UnitId = "unit_times",
                }
            );
    }
}
