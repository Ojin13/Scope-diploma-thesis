using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Database.Seeding;

public static class HabitUnitSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedHabitUnits(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<HabitUnitEntity>()
            .HasData(
                // Repetition units
                new HabitUnitEntity
                {
                    Id = "unit_times",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "times",
                    UnitType = UnitType.Times,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                // Time units
                new HabitUnitEntity
                {
                    Id = "unit_second",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "second",
                    UnitType = UnitType.Time,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                new HabitUnitEntity
                {
                    Id = "unit_minute",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "minute",
                    UnitType = UnitType.Time,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                new HabitUnitEntity
                {
                    Id = "unit_hour",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "hour",
                    UnitType = UnitType.Time,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                // Weight units
                new HabitUnitEntity
                {
                    Id = "unit_gram",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "gram",
                    UnitType = UnitType.Weight,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                new HabitUnitEntity
                {
                    Id = "unit_kg",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "kg",
                    UnitType = UnitType.Weight,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                // Volume units
                new HabitUnitEntity
                {
                    Id = "unit_ml",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "ml",
                    UnitType = UnitType.Volume,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                new HabitUnitEntity
                {
                    Id = "unit_liter",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "liter",
                    UnitType = UnitType.Volume,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                // Distance units
                new HabitUnitEntity
                {
                    Id = "unit_cm",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "cm",
                    UnitType = UnitType.Length,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                new HabitUnitEntity
                {
                    Id = "unit_meter",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "meter",
                    UnitType = UnitType.Length,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                },
                new HabitUnitEntity
                {
                    Id = "unit_km",
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "km",
                    UnitType = UnitType.Length,
                    IsGlobal = true,
                    IsArchived = false,
                    IsTemplate = false,
                    IsClonedFromPremade = false,
                }
            );
    }
}
