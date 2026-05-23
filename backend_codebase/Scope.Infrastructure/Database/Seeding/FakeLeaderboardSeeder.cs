using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Entities.Users;
using Scope.Infrastructure.Entities.Inventory;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Database.Seeding;

// Seeds 18 fake users with gear so the leaderboard has something to show.
// Ids are deterministic and use the fake-lb- prefix to avoid collisions
// with real users. Formulas match the ones on the Flutter client.
public static class FakeLeaderboardSeeder
{
    private const int FakeUserCount = 18;
    private const string IdPrefix = "fake-lb-";

    private static readonly DateTime BaseDateUtc = new(2026, 1, 15, 12, 0, 0, DateTimeKind.Utc);

    // Exponential scaling constants (from ExponentialScaling.dart)
    private const int WeaponBase = 35;
    private const int HpBase = 120;
    private const double GrowthRate = 1.05;

    // Identity stat targets (linear interpolation, from ItemBudgetCalculator)
    private const int SpeedBase = 4;
    private const int SpeedMax = 70;
    private const int LuckBase = 6;
    private const int LuckMax = 82;
    private const int ArmorTargetBase = 3;
    private const int ArmorTargetMax = 50;
    private const int MagicDefTargetBase = 2;
    private const int MagicDefTargetMax = 35;

    // Slot budget shares
    private static readonly Dictionary<EquipmentSlot, double> SlotShares = new()
    {
        { EquipmentSlot.Weapon, 0.25 },
        { EquipmentSlot.Armor, 0.20 },
        { EquipmentSlot.Helmet, 0.12 },
        { EquipmentSlot.Gloves, 0.10 },
        { EquipmentSlot.Shoes, 0.10 },
        { EquipmentSlot.Belt, 0.08 },
        { EquipmentSlot.Ring, 0.08 },
        { EquipmentSlot.Necklace, 0.07 },
    };

    // Stat BU costs (budget units per 1 stat point)
    private static readonly Dictionary<string, double> StatBuCost = new()
    {
        { "attackPower", 1 },
        { "magicPower", 1 },
        { "armorPoints", 12 },
        { "magicDefensePoints", 12 },
        { "maxHp", 0.5 },
        { "speedPoints", 12 },
        { "luckPoints", 3 },
    };

    // Rarity constants
    private static readonly Dictionary<ItemRarity, double> RarityMultipliers = new()
    {
        { ItemRarity.Common, 1.0 },
        { ItemRarity.Rare, 1.25 },
        { ItemRarity.Epic, 1.5 },
        { ItemRarity.Legendary, 2.0 },
    };

    private static readonly Dictionary<ItemRarity, double> RarityPricePremiums = new()
    {
        { ItemRarity.Common, 1.0 },
        { ItemRarity.Rare, 1.5 },
        { ItemRarity.Epic, 2.0 },
        { ItemRarity.Legendary, 3.0 },
    };

    private static readonly Dictionary<EquipmentSlot, double> SlotDiscounts = new()
    {
        { EquipmentSlot.Weapon, 0.0 },
        { EquipmentSlot.Armor, 0.0 },
        { EquipmentSlot.Helmet, 0.15 },
        { EquipmentSlot.Gloves, 0.25 },
        { EquipmentSlot.Shoes, 0.25 },
        { EquipmentSlot.Belt, 0.35 },
        { EquipmentSlot.Ring, 0.35 },
        { EquipmentSlot.Necklace, 0.50 },
    };

    private const double GoldPerBu = 0.5;
    private const double BonusBudgetFraction = 0.25;
    private const double MaxVariance = 0.10;

    // XP constants (from ExperienceService.dart)
    private const int LevelBaseXp = 50;
    private const int CapLevel = 20;

    // Identity stat budget
    private const int SkillPointsPerLevel = 3;
    private const int MaxStatValue = 99;

    // Level assignments (bottom-heavy: 12 at 1-4, 6 at 5-7)
    private static readonly int[] UserLevels =
    [
        1,
        1,
        1,
        1, // 4 users at level 1
        2,
        2,
        2, // 3 users at level 2
        3,
        3,
        3, // 3 users at level 3
        4,
        4, // 2 users at level 4
        5,
        5, // 2 users at level 5
        6,
        6, // 2 users at level 6
        7,
        7, // 2 users at level 7
    ];

    // Public entry point

    public static void SeedFakeLeaderboardData(this ModelBuilder modelBuilder)
    {
        var users = new List<UserEntity>(FakeUserCount);
        var items = new List<ItemInstanceEntity>();
        var equippedItems = new List<EquippedItemEntity>();

        for (var i = 0; i < FakeUserCount; i++)
        {
            var userId = $"{IdPrefix}user-{i:D3}";
            var username = Usernames[i];
            var level = UserLevels[i];
            var expAmount = GetExpForLevel(level, i);
            var avatarClass = (AvatarClass)(i % 4);
            var createdAt = BaseDateUtc.AddHours(-i * 7);

            var (armor, strength, intelligence, speed, luck, vitality) = GetAllocatedStats(
                avatarClass,
                level,
                i
            );

            users.Add(
                new UserEntity
                {
                    Id = userId,
                    UserName = username,
                    Email =
                        $"{username.ToLowerInvariant().Replace(" ", "").Replace("'", "")}@scope-fake.test",
                    IsAnonymous = false,
                    EncryptedEncryptionKey = "fake-key-not-real",
                    HmacKey = "fake-hmac-not-real",
                    GoldAmount = 0,
                    ExpAmount = expAmount,
                    AvatarClass = avatarClass,
                    HasCompletedChecklist = level >= 3,
                    Armor = armor,
                    Strength = strength,
                    Intelligence = intelligence,
                    Speed = speed,
                    Luck = luck,
                    Vitality = vitality,
                    RealLifeStrength = 30 + Hash(i, 101) % 41,
                    RealLifeIntelligence = 30 + Hash(i, 102) % 41,
                    RealLifeSocial = 30 + Hash(i, 103) % 41,
                    RealLifeVitality = 30 + Hash(i, 104) % 41,
                    RealLifeClarity = 30 + Hash(i, 105) % 41,
                    RealLifeCharisma = 30 + Hash(i, 106) % 41,
                    RealLifeWillpower = 30 + Hash(i, 107) % 41,
                    CreatedAt = createdAt,
                    UpdatedAt = createdAt,
                    IsDeleted = false,
                }
            );

            // Generate equipped items
            var slots = GetEquippedSlots(level, i);
            foreach (var slot in slots)
            {
                var itemId = $"{IdPrefix}item-{i:D3}-{slot.ToString().ToLowerInvariant()}";
                var rarity = RollRarity(level, slot, i);
                var itemLevel = RollItemLevel(level, rarity, i, slot);
                var template = PickTemplate(slot, avatarClass, i);
                var variance = GetVarianceFactor(i, slot);

                // Roll bonus stat count (0..maxBonusStatCount) - any rarity can roll bonus stats
                var maxBonusCount = RollMaxBonusStatCount(rarity);
                var bonusCount = Hash(i, (int)slot * 41 + 29) % (maxBonusCount + 1);
                var baseFraction = bonusCount == 0 ? 1.0 : 1.0 - BonusBudgetFraction;

                var baseStats = ComputeBaseStats(
                    template,
                    itemLevel,
                    rarity,
                    variance,
                    baseFraction
                );
                var bonusStats =
                    bonusCount > 0
                        ? ComputeBonusStats(
                            template,
                            itemLevel,
                            rarity,
                            variance,
                            i,
                            slot,
                            bonusCount
                        )
                        : "{}";
                var buyPrice = ComputePrice(itemLevel, template.ItemType, rarity);

                items.Add(
                    new ItemInstanceEntity
                    {
                        Id = itemId,
                        UserId = userId,
                        Name = template.Name,
                        Description = template.Description,
                        ImagePath = template.ImagePath,
                        ItemType = template.ItemType,
                        BaseStats = baseStats,
                        BonusStats = bonusStats,
                        BuyPrice = buyPrice,
                        ItemLevel = itemLevel,
                        Rarity = rarity,
                        CreatedAt = createdAt,
                        UpdatedAt = createdAt,
                        IsDeleted = false,
                    }
                );

                equippedItems.Add(
                    new EquippedItemEntity
                    {
                        Id = $"{IdPrefix}eq-{i:D3}-{slot.ToString().ToLowerInvariant()}",
                        UserId = userId,
                        Slot = slot,
                        ItemInstanceId = itemId,
                        CreatedAt = createdAt,
                        UpdatedAt = createdAt,
                        IsDeleted = false,
                    }
                );
            }
        }

        modelBuilder.Entity<UserEntity>().HasData(users);
        modelBuilder.Entity<ItemInstanceEntity>().HasData(items);
        modelBuilder.Entity<EquippedItemEntity>().HasData(equippedItems);
    }

    // XP Formulas (matching ExperienceService.dart)

    private static int GetExpForLevel(int level, int index)
    {
        // Cumulative XP to reach this level
        int baseExp;
        if (level <= 1)
        {
            baseExp = 0;
        }
        else if (level <= CapLevel + 1)
        {
            baseExp = LevelBaseXp * (level - 1) * level / 2;
        }
        else
        {
            var quadraticPart = LevelBaseXp * CapLevel * (CapLevel + 1) / 2;
            var flatLevels = level - (CapLevel + 1);
            baseExp = quadraticPart + flatLevels * LevelBaseXp * CapLevel;
        }

        // Add deterministic progress within current level (0-80%)
        var nextThreshold = level <= CapLevel ? LevelBaseXp * level : LevelBaseXp * CapLevel;
        var progress = (int)(nextThreshold * (Hash(index, 42) % 80) / 100.0);
        return baseExp + progress;
    }

    // Equipment Slot Assignment

    private static readonly EquipmentSlot[] AllSlots =
    [
        EquipmentSlot.Weapon,
        EquipmentSlot.Armor,
        EquipmentSlot.Helmet,
        EquipmentSlot.Shoes,
        EquipmentSlot.Gloves,
        EquipmentSlot.Belt,
        EquipmentSlot.Ring,
        EquipmentSlot.Necklace,
    ];

    private static List<EquipmentSlot> GetEquippedSlots(int level, int index)
    {
        var slotCount = level switch
        {
            1 => 0, // Just created account
            2 => Hash(index, 11) % 2, // 0-1 items
            3 => 1 + Hash(index, 13) % 2, // 1-2 items
            4 => 2 + Hash(index, 17) % 3, // 2-4 items
            5 => 5 + Hash(index, 19) % 2, // 5-6 items
            6 => 6 + Hash(index, 23) % 2, // 6-7 items
            _ => 8, // All slots filled
        };

        return AllSlots.Take(Math.Min(slotCount, AllSlots.Length)).ToList();
    }

    // Rarity Rolling

    private static ItemRarity RollRarity(int level, EquipmentSlot slot, int index)
    {
        var roll = Hash(index, (int)slot * 13 + 37) % 100;

        return level switch
        {
            // Levels 1-4: 95% common, 5% rare
            <= 4 => roll < 5 ? ItemRarity.Rare : ItemRarity.Common,
            // Levels 5-9: 75% common, 20% rare, 5% epic
            <= 9 => roll switch
            {
                < 5 => ItemRarity.Epic,
                < 25 => ItemRarity.Rare,
                _ => ItemRarity.Common,
            },
            // Levels 10-15: 55% common, 30% rare, 12% epic, 3% legendary
            _ => roll switch
            {
                < 3 => ItemRarity.Legendary,
                < 15 => ItemRarity.Epic,
                < 45 => ItemRarity.Rare,
                _ => ItemRarity.Common,
            },
        };
    }

    private static int RollItemLevel(int level, ItemRarity rarity, int index, EquipmentSlot slot)
    {
        if (rarity == ItemRarity.Common)
        {
            return level;
        }

        // Rare+ items can be +0 to +3 above player level
        var bonus = Hash(index, (int)slot * 7 + 53) % 4;
        return level + bonus;
    }

    // Item Budget Calculator (ported from ItemBudgetCalculator.dart)

    private static int BaselineAt(double baseValue, int level)
    {
        var safeLevel = Math.Clamp(level, 1, 99);
        return (int)Math.Round(baseValue * Math.Pow(GrowthRate, safeLevel - 1));
    }

    private static int SpeedTarget(int level) =>
        SpeedBase + (int)Math.Floor((SpeedMax - SpeedBase) * (Math.Clamp(level, 1, 99) - 1) / 98.0);

    private static int LuckTarget(int level) =>
        LuckBase + (int)Math.Floor((LuckMax - LuckBase) * (Math.Clamp(level, 1, 99) - 1) / 98.0);

    private static int ArmorTarget(int level) =>
        ArmorTargetBase
        + (int)
            Math.Floor((ArmorTargetMax - ArmorTargetBase) * (Math.Clamp(level, 1, 99) - 1) / 98.0);

    private static int MagicDefTarget(int level) =>
        MagicDefTargetBase
        + (int)
            Math.Floor(
                (MagicDefTargetMax - MagicDefTargetBase) * (Math.Clamp(level, 1, 99) - 1) / 98.0
            );

    private static double TotalBudgetAtLevel(int level)
    {
        var safeLevel = Math.Clamp(level, 1, 99);
        var weaponBaseline = BaselineAt(WeaponBase, safeLevel);
        var hpBaseline = BaselineAt(HpBase, safeLevel);
        var offensiveBu = 2.0 * weaponBaseline;
        var hpBu = hpBaseline * 0.5;
        var armorBu = ArmorTarget(safeLevel) * StatBuCost["armorPoints"];
        var mdrBu = MagicDefTarget(safeLevel) * StatBuCost["magicDefensePoints"];
        var speedBu = SpeedTarget(safeLevel) * StatBuCost["speedPoints"];
        var luckBu = LuckTarget(safeLevel) * StatBuCost["luckPoints"];

        return offensiveBu + hpBu + armorBu + mdrBu + speedBu + luckBu;
    }

    // Stat Computation

    private static string ComputeBaseStats(
        TemplateData template,
        int level,
        ItemRarity rarity,
        double varianceFactor,
        double baseBudgetFraction
    )
    {
        var totalBu = TotalBudgetAtLevel(level);
        var slotShare = SlotShares[template.Slot];
        var slotBudget = totalBu * slotShare * RarityMultipliers[rarity] * baseBudgetFraction;

        var stats = new Dictionary<string, int>();
        foreach (var (statName, weight) in template.StatWeights)
        {
            if (!StatBuCost.TryGetValue(statName, out var cost))
            {
                continue;
            }

            var budgetForStat = slotBudget * weight;
            var points = (int)Math.Floor(budgetForStat / cost);

            if (varianceFactor != 0)
            {
                points = (int)Math.Round(points * (1.0 + varianceFactor));
            }

            if (points > 0)
            {
                stats[statName] = points;
            }
        }

        // Ensure minimum 1 point for all template stats
        foreach (var statName in template.StatWeights.Keys)
        {
            stats.TryAdd(statName, 1);
        }

        return StatsToJson(stats);
    }

    private static int RollMaxBonusStatCount(ItemRarity rarity)
    {
        return rarity switch
        {
            ItemRarity.Common => 1,
            ItemRarity.Rare => 1,
            ItemRarity.Epic => 2,
            ItemRarity.Legendary => 3,
            _ => 1,
        };
    }

    private static string ComputeBonusStats(
        TemplateData template,
        int level,
        ItemRarity rarity,
        double varianceFactor,
        int userIndex,
        EquipmentSlot slot,
        int bonusCount
    )
    {
        // Pick bonus stat keys not in template
        var allStatKeys = StatBuCost.Keys.ToList();
        var templateKeys = template.StatWeights.Keys.ToHashSet();
        var available = allStatKeys.Where(k => !templateKeys.Contains(k)).ToList();

        if (available.Count == 0)
        {
            return "{}";
        }

        var count = Math.Min(bonusCount, available.Count);

        // Deterministic selection
        var startIdx = Hash(userIndex, (int)slot * 31) % available.Count;
        var selected = new List<string>();
        for (var j = 0; j < count; j++)
        {
            selected.Add(available[(startIdx + j) % available.Count]);
        }

        var totalBu = TotalBudgetAtLevel(level);
        var slotShare = SlotShares[template.Slot];
        var bonusBudget = totalBu * slotShare * RarityMultipliers[rarity] * BonusBudgetFraction;
        var perStatBudget = bonusBudget / count;

        var stats = new Dictionary<string, int>();
        foreach (var statKey in selected)
        {
            if (!StatBuCost.TryGetValue(statKey, out var cost))
            {
                continue;
            }

            var points = (int)Math.Floor(perStatBudget / cost);
            if (varianceFactor != 0)
            {
                points = (int)Math.Round(points * (1.0 + varianceFactor));
            }

            stats[statKey] = Math.Max(1, points);
        }

        return StatsToJson(stats);
    }

    private static int ComputePrice(int level, ItemType itemType, ItemRarity rarity)
    {
        var slot = ItemTypeToSlot(itemType);
        var totalBu = TotalBudgetAtLevel(level);
        var statBudget = totalBu * RarityMultipliers[rarity];
        var basePrice = statBudget * GoldPerBu * RarityPricePremiums[rarity];
        var discount = SlotDiscounts.GetValueOrDefault(slot, 0.0);
        return (int)(basePrice * (1.0 - discount));
    }

    // Identity Stats (Partial Allocation)

    private static (
        int Armor,
        int Strength,
        int Intelligence,
        int Speed,
        int Luck,
        int Vitality
    ) GetBaselineStats(AvatarClass avatarClass)
    {
        return avatarClass switch
        {
            AvatarClass.Knight => (5, 3, 1, 2, 1, 5),
            AvatarClass.Wizard => (1, 2, 9, 2, 2, 1),
            AvatarClass.Archer => (2, 3, 1, 3, 5, 3),
            AvatarClass.Rogue => (1, 3, 1, 6, 3, 3),
            _ => (3, 3, 3, 3, 3, 3),
        };
    }

    private static (
        int Armor,
        int Strength,
        int Intelligence,
        int Speed,
        int Luck,
        int Vitality
    ) GetAllocatedStats(AvatarClass avatarClass, int level, int _)
    {
        var baseline = GetBaselineStats(avatarClass);
        var pointsToSpend = Math.Max(0, (level - 1) * SkillPointsPerLevel);

        // Class affinity weights for allocation
        var weights = avatarClass switch
        {
            AvatarClass.Knight => new[] { 3.0, 2.0, 0.5, 1.0, 0.5, 3.0 },
            AvatarClass.Wizard => new[] { 0.5, 0.5, 3.0, 1.0, 1.5, 0.5 },
            AvatarClass.Archer => new[] { 1.0, 2.0, 0.5, 2.0, 2.5, 1.0 },
            AvatarClass.Rogue => new[] { 0.5, 1.5, 0.5, 3.0, 2.0, 1.5 },
            _ => new[] { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
        };

        var totalWeight = weights.Sum();
        var stats = new[]
        {
            baseline.Armor,
            baseline.Strength,
            baseline.Intelligence,
            baseline.Speed,
            baseline.Luck,
            baseline.Vitality,
        };

        // Distribute points weighted by class affinity
        var remaining = pointsToSpend;
        for (var s = 0; s < 6 && remaining > 0; s++)
        {
            var share = (int)Math.Round(pointsToSpend * weights[s] / totalWeight);
            var toAdd = Math.Min(share, remaining);
            toAdd = Math.Min(toAdd, MaxStatValue - stats[s]);
            stats[s] += toAdd;
            remaining -= toAdd;
        }

        // Distribute any remaining points to highest-weight stat
        if (remaining > 0)
        {
            var bestStat = Array.IndexOf(weights, weights.Max());
            var toAdd = Math.Min(remaining, MaxStatValue - stats[bestStat]);
            stats[bestStat] += toAdd;
        }

        return (stats[0], stats[1], stats[2], stats[3], stats[4], stats[5]);
    }

    // Template Data & Selection

    // ReSharper disable NotAccessedPositionalProperty.Local
    private record TemplateData(
        string TemplateId,
        string Name,
        string Description,
        ItemType ItemType,
        EquipmentSlot Slot,
        Dictionary<string, double> StatWeights,
        string ImagePath,
        AvatarClass? ClassAffinity = null
    );

    // ReSharper restore NotAccessedPositionalProperty.Local

    private static TemplateData PickTemplate(EquipmentSlot slot, AvatarClass avatarClass, int index)
    {
        var templates = slot switch
        {
            EquipmentSlot.Weapon => avatarClass switch
            {
                AvatarClass.Knight => KnightWeapons,
                AvatarClass.Wizard => WizardWeapons,
                AvatarClass.Archer => ArcherWeapons,
                AvatarClass.Rogue => RogueWeapons,
                _ => KnightWeapons,
            },
            EquipmentSlot.Armor => avatarClass switch
            {
                AvatarClass.Knight => KnightArmors,
                AvatarClass.Wizard => WizardArmors,
                AvatarClass.Archer => ArcherArmors,
                AvatarClass.Rogue => RogueArmors,
                _ => KnightArmors,
            },
            EquipmentSlot.Helmet => Helmets,
            EquipmentSlot.Gloves => Gloves,
            EquipmentSlot.Shoes => Shoes,
            EquipmentSlot.Ring => Rings,
            EquipmentSlot.Necklace => Necklaces,
            EquipmentSlot.Belt => Belts,
            _ => Helmets,
        };

        return templates[Hash(index, (int)slot * 7) % templates.Length];
    }

    // Helpers

    private static double GetVarianceFactor(int index, EquipmentSlot slot)
    {
        // Deterministic variance in [-0.10, +0.10]
        var raw = Hash(index, (int)slot * 19 + 71) % 201; // 0-200
        return (raw - 100) * MaxVariance / 100.0;
    }

    private static EquipmentSlot ItemTypeToSlot(ItemType itemType)
    {
        return itemType switch
        {
            ItemType.Weapon => EquipmentSlot.Weapon,
            ItemType.Armor => EquipmentSlot.Armor,
            ItemType.Helmet => EquipmentSlot.Helmet,
            ItemType.Gloves => EquipmentSlot.Gloves,
            ItemType.Shoes => EquipmentSlot.Shoes,
            ItemType.Ring => EquipmentSlot.Ring,
            ItemType.Necklace => EquipmentSlot.Necklace,
            ItemType.Belt => EquipmentSlot.Belt,
            _ => EquipmentSlot.Weapon,
        };
    }

    private static string StatsToJson(Dictionary<string, int> stats)
    {
        if (stats.Count == 0)
        {
            return "{}";
        }

        var pairs = stats.Select(kv => $"\"{kv.Key}\":{kv.Value}");
        return $"{{{string.Join(",", pairs)}}}";
    }

    // Deterministic pseudo random hash so the seeded values stay the same
    // across builds.
    private static int Hash(int index, int salt)
    {
        var hash = (index * 2654435761L + salt * 40503L) & 0x7FFFFFFF;
        return (int)(hash % 1000);
    }

    // Item Template Tables

    private static string AssetPath(string templateId) =>
        $"lib/app/assets/images/items/{templateId}.png";

    // --- Knight Weapons ---
    private static readonly TemplateData[] KnightWeapons =
    [
        new(
            "knight-wep-1",
            "Iron Sword",
            "A sturdy blade forged from common iron.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 1.0 } },
            AssetPath("knight-wep-1"),
            AvatarClass.Knight
        ),
        new(
            "knight-wep-2",
            "Raider's Blade",
            "A lighter sword favored by swift fighters.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.80 }, { "speedPoints", 0.20 } },
            AssetPath("knight-wep-2"),
            AvatarClass.Knight
        ),
        new(
            "knight-wep-3",
            "War Hammer",
            "A heavy hammer that bolsters the wielder.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.70 }, { "maxHp", 0.30 } },
            AssetPath("knight-wep-3"),
            AvatarClass.Knight
        ),
        new(
            "knight-wep-4",
            "Fortune's Edge",
            "A lucky blade that finds weak points.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.70 }, { "luckPoints", 0.30 } },
            AssetPath("knight-wep-4"),
            AvatarClass.Knight
        ),
    ];

    // --- Wizard Weapons ---
    private static readonly TemplateData[] WizardWeapons =
    [
        new(
            "wizard-wep-1",
            "Oak Staff",
            "A gnarled staff humming with arcane energy.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "magicPower", 1.0 } },
            AssetPath("wizard-wep-1"),
            AvatarClass.Wizard
        ),
        new(
            "wizard-wep-2",
            "Crystal Wand",
            "A slender wand that channels spells swiftly.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "magicPower", 0.80 }, { "speedPoints", 0.20 } },
            AssetPath("wizard-wep-2"),
            AvatarClass.Wizard
        ),
        new(
            "wizard-wep-3",
            "Warden Staff",
            "A protective staff that shields its bearer.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "magicPower", 0.65 }, { "magicDefensePoints", 0.35 } },
            AssetPath("wizard-wep-3"),
            AvatarClass.Wizard
        ),
        new(
            "wizard-wep-4",
            "Chaos Orb",
            "An unstable orb that amplifies critical strikes.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "magicPower", 0.70 }, { "luckPoints", 0.30 } },
            AssetPath("wizard-wep-4"),
            AvatarClass.Wizard
        ),
    ];

    // --- Archer Weapons ---
    private static readonly TemplateData[] ArcherWeapons =
    [
        new(
            "archer-wep-1",
            "Short Bow",
            "A reliable bow with decent draw weight.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 1.0 } },
            AssetPath("archer-wep-1"),
            AvatarClass.Archer
        ),
        new(
            "archer-wep-2",
            "Gale Bow",
            "A light bow that fires with blinding speed.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.75 }, { "speedPoints", 0.25 } },
            AssetPath("archer-wep-2"),
            AvatarClass.Archer
        ),
        new(
            "archer-wep-3",
            "Hunter's Longbow",
            "A powerful bow that bolsters endurance.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.70 }, { "maxHp", 0.30 } },
            AssetPath("archer-wep-3"),
            AvatarClass.Archer
        ),
        new(
            "archer-wep-4",
            "Marked Crossbow",
            "A crossbow that always finds its mark.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.70 }, { "luckPoints", 0.30 } },
            AssetPath("archer-wep-4"),
            AvatarClass.Archer
        ),
    ];

    // --- Rogue Weapons ---
    private static readonly TemplateData[] RogueWeapons =
    [
        new(
            "rogue-wep-1",
            "Iron Daggers",
            "A pair of sharp iron daggers.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 1.0 } },
            AssetPath("rogue-wep-1"),
            AvatarClass.Rogue
        ),
        new(
            "rogue-wep-2",
            "Quicksilver Knives",
            "Lightweight throwing knives for rapid strikes.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.70 }, { "speedPoints", 0.30 } },
            AssetPath("rogue-wep-2"),
            AvatarClass.Rogue
        ),
        new(
            "rogue-wep-3",
            "Gambler's Stiletto",
            "A stiletto that rewards the bold.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.65 }, { "luckPoints", 0.35 } },
            AssetPath("rogue-wep-3"),
            AvatarClass.Rogue
        ),
        new(
            "rogue-wep-4",
            "Venom Blade",
            "A toxic blade that weakens defenses.",
            ItemType.Weapon,
            EquipmentSlot.Weapon,
            new() { { "attackPower", 0.75 }, { "armorPoints", 0.25 } },
            AssetPath("rogue-wep-4"),
            AvatarClass.Rogue
        ),
    ];

    // --- Knight Armor ---
    private static readonly TemplateData[] KnightArmors =
    [
        new(
            "knight-arm-1",
            "Iron Chestplate",
            "Heavy iron plate that absorbs blows.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new() { { "armorPoints", 0.55 }, { "maxHp", 0.45 } },
            AssetPath("knight-arm-1"),
            AvatarClass.Knight
        ),
        new(
            "knight-arm-2",
            "Bulwark Mail",
            "Chainmail reinforced against magic.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.45 },
                { "magicDefensePoints", 0.30 },
                { "maxHp", 0.25 },
            },
            AssetPath("knight-arm-2"),
            AvatarClass.Knight
        ),
        new(
            "knight-arm-3",
            "Skirmisher Plate",
            "Lighter plate that allows quick movement.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.50 },
                { "speedPoints", 0.25 },
                { "maxHp", 0.25 },
            },
            AssetPath("knight-arm-3"),
            AvatarClass.Knight
        ),
        new(
            "knight-arm-4",
            "Warlord's Cuirass",
            "A commanding breastplate that inspires fortune.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.50 },
                { "luckPoints", 0.25 },
                { "maxHp", 0.25 },
            },
            AssetPath("knight-arm-4"),
            AvatarClass.Knight
        ),
    ];

    // --- Wizard Armor ---
    private static readonly TemplateData[] WizardArmors =
    [
        new(
            "wizard-arm-1",
            "Apprentice Robe",
            "A simple robe woven with protective wards.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new() { { "magicDefensePoints", 0.55 }, { "maxHp", 0.45 } },
            AssetPath("wizard-arm-1"),
            AvatarClass.Wizard
        ),
        new(
            "wizard-arm-2",
            "Arcane Vestment",
            "An enchanted vestment that amplifies magic.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "magicDefensePoints", 0.40 },
                { "magicPower", 0.35 },
                { "maxHp", 0.25 },
            },
            AssetPath("wizard-arm-2"),
            AvatarClass.Wizard
        ),
        new(
            "wizard-arm-3",
            "Fortified Robe",
            "A heavily padded robe for dangerous situations.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.40 },
                { "magicDefensePoints", 0.30 },
                { "maxHp", 0.30 },
            },
            AssetPath("wizard-arm-3"),
            AvatarClass.Wizard
        ),
        new(
            "wizard-arm-4",
            "Scholar's Cloak",
            "A flowing cloak that moves with uncanny grace.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "magicDefensePoints", 0.45 },
                { "speedPoints", 0.25 },
                { "maxHp", 0.30 },
            },
            AssetPath("wizard-arm-4"),
            AvatarClass.Wizard
        ),
    ];

    // --- Archer Armor ---
    private static readonly TemplateData[] ArcherArmors =
    [
        new(
            "archer-arm-1",
            "Leather Jerkin",
            "Tough leather that allows full range of motion.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new() { { "armorPoints", 0.50 }, { "maxHp", 0.50 } },
            AssetPath("archer-arm-1"),
            AvatarClass.Archer
        ),
        new(
            "archer-arm-2",
            "Ranger's Hide",
            "Treated hide armor with magic-resistant stitching.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.40 },
                { "magicDefensePoints", 0.30 },
                { "maxHp", 0.30 },
            },
            AssetPath("archer-arm-2"),
            AvatarClass.Archer
        ),
        new(
            "archer-arm-3",
            "Windrunner Vest",
            "A lightweight vest for maximum agility.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.40 },
                { "speedPoints", 0.30 },
                { "maxHp", 0.30 },
            },
            AssetPath("archer-arm-3"),
            AvatarClass.Archer
        ),
        new(
            "archer-arm-4",
            "Marksman's Coat",
            "A coat that steadies the hand and sharpens aim.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.45 },
                { "luckPoints", 0.30 },
                { "maxHp", 0.25 },
            },
            AssetPath("archer-arm-4"),
            AvatarClass.Archer
        ),
    ];

    // --- Rogue Armor ---
    private static readonly TemplateData[] RogueArmors =
    [
        new(
            "rogue-arm-1",
            "Shadow Leathers",
            "Dark leather crafted for stealth.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new() { { "armorPoints", 0.50 }, { "maxHp", 0.50 } },
            AssetPath("rogue-arm-1"),
            AvatarClass.Rogue
        ),
        new(
            "rogue-arm-2",
            "Nightwalker Tunic",
            "A tunic that makes the wearer hard to hit.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.35 },
                { "speedPoints", 0.35 },
                { "maxHp", 0.30 },
            },
            AssetPath("rogue-arm-2"),
            AvatarClass.Rogue
        ),
        new(
            "rogue-arm-3",
            "Trickster's Garb",
            "Clothing that brings uncanny luck in battle.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.40 },
                { "luckPoints", 0.35 },
                { "maxHp", 0.25 },
            },
            AssetPath("rogue-arm-3"),
            AvatarClass.Rogue
        ),
        new(
            "rogue-arm-4",
            "Warded Cloak",
            "A cloak imbued with faint protective enchantments.",
            ItemType.Armor,
            EquipmentSlot.Armor,
            new()
            {
                { "armorPoints", 0.35 },
                { "magicDefensePoints", 0.35 },
                { "maxHp", 0.30 },
            },
            AssetPath("rogue-arm-4"),
            AvatarClass.Rogue
        ),
    ];

    // --- Shared Slots ---
    private static readonly TemplateData[] Helmets =
    [
        new(
            "helmet-1",
            "Iron Helm",
            "A solid iron helmet that protects the skull.",
            ItemType.Helmet,
            EquipmentSlot.Helmet,
            new() { { "armorPoints", 0.60 }, { "maxHp", 0.40 } },
            AssetPath("helmet-1")
        ),
        new(
            "helmet-2",
            "Mystic Hood",
            "A hood woven with magic-resistant thread.",
            ItemType.Helmet,
            EquipmentSlot.Helmet,
            new() { { "magicDefensePoints", 0.55 }, { "armorPoints", 0.45 } },
            AssetPath("helmet-2")
        ),
        new(
            "helmet-3",
            "Guardian's Coif",
            "A thick coif that bolsters vitality.",
            ItemType.Helmet,
            EquipmentSlot.Helmet,
            new() { { "maxHp", 0.55 }, { "armorPoints", 0.45 } },
            AssetPath("helmet-3")
        ),
        new(
            "helmet-4",
            "Berserker's Cap",
            "A cap that sharpens offensive instincts.",
            ItemType.Helmet,
            EquipmentSlot.Helmet,
            new() { { "attackPower", 0.55 }, { "armorPoints", 0.45 } },
            AssetPath("helmet-4")
        ),
    ];

    private static readonly TemplateData[] Gloves =
    [
        new(
            "gloves-1",
            "Iron Gauntlets",
            "Heavy gauntlets that add force to strikes.",
            ItemType.Gloves,
            EquipmentSlot.Gloves,
            new() { { "attackPower", 1.0 } },
            AssetPath("gloves-1")
        ),
        new(
            "gloves-2",
            "Thief's Grips",
            "Nimble gloves that sharpen reflexes.",
            ItemType.Gloves,
            EquipmentSlot.Gloves,
            new() { { "attackPower", 0.60 }, { "luckPoints", 0.40 } },
            AssetPath("gloves-2")
        ),
        new(
            "gloves-3",
            "Windcatcher Gloves",
            "Light gloves that enhance hand speed.",
            ItemType.Gloves,
            EquipmentSlot.Gloves,
            new() { { "attackPower", 0.65 }, { "speedPoints", 0.35 } },
            AssetPath("gloves-3")
        ),
        new(
            "gloves-4",
            "Channeling Wraps",
            "Arcane wraps that focus magical energy.",
            ItemType.Gloves,
            EquipmentSlot.Gloves,
            new() { { "magicPower", 0.60 }, { "magicDefensePoints", 0.40 } },
            AssetPath("gloves-4")
        ),
    ];

    private static readonly TemplateData[] Shoes =
    [
        new(
            "shoes-1",
            "Traveler's Boots",
            "Sturdy boots built for long marches.",
            ItemType.Shoes,
            EquipmentSlot.Shoes,
            new() { { "speedPoints", 0.55 }, { "armorPoints", 0.45 } },
            AssetPath("shoes-1")
        ),
        new(
            "shoes-2",
            "Ironshod Greaves",
            "Armored greaves that sacrifice speed for protection.",
            ItemType.Shoes,
            EquipmentSlot.Shoes,
            new() { { "armorPoints", 0.60 }, { "maxHp", 0.40 } },
            AssetPath("shoes-2")
        ),
        new(
            "shoes-3",
            "Strider Sandals",
            "Lightweight sandals that let the wearer glide.",
            ItemType.Shoes,
            EquipmentSlot.Shoes,
            new() { { "speedPoints", 0.60 }, { "maxHp", 0.40 } },
            AssetPath("shoes-3")
        ),
        new(
            "shoes-4",
            "Gambler's Treads",
            "Boots that bring luck on every step.",
            ItemType.Shoes,
            EquipmentSlot.Shoes,
            new() { { "luckPoints", 0.50 }, { "speedPoints", 0.50 } },
            AssetPath("shoes-4")
        ),
    ];

    private static readonly TemplateData[] Rings =
    [
        new(
            "ring-1",
            "Fortune's Band",
            "A ring that brings luck to its wearer.",
            ItemType.Ring,
            EquipmentSlot.Ring,
            new() { { "luckPoints", 1.0 } },
            AssetPath("ring-1")
        ),
        new(
            "ring-2",
            "Ring of Strength",
            "A heavy ring that augments raw power.",
            ItemType.Ring,
            EquipmentSlot.Ring,
            new() { { "attackPower", 1.0 } },
            AssetPath("ring-2")
        ),
        new(
            "ring-3",
            "Arcane Signet",
            "A signet ring pulsing with magical energy.",
            ItemType.Ring,
            EquipmentSlot.Ring,
            new() { { "magicPower", 1.0 } },
            AssetPath("ring-3")
        ),
        new(
            "ring-4",
            "Bulwark Ring",
            "A thick ring that toughens the body.",
            ItemType.Ring,
            EquipmentSlot.Ring,
            new() { { "armorPoints", 0.50 }, { "maxHp", 0.50 } },
            AssetPath("ring-4")
        ),
    ];

    private static readonly TemplateData[] Necklaces =
    [
        new(
            "necklace-1",
            "Mystic Pendant",
            "A pendant that amplifies magical ability.",
            ItemType.Necklace,
            EquipmentSlot.Necklace,
            new() { { "magicPower", 1.0 } },
            AssetPath("necklace-1")
        ),
        new(
            "necklace-2",
            "Warding Amulet",
            "An amulet that deflects hostile spells.",
            ItemType.Necklace,
            EquipmentSlot.Necklace,
            new() { { "magicDefensePoints", 0.55 }, { "magicPower", 0.45 } },
            AssetPath("necklace-2")
        ),
        new(
            "necklace-3",
            "Vitality Charm",
            "A charm that pulses with life force.",
            ItemType.Necklace,
            EquipmentSlot.Necklace,
            new() { { "maxHp", 0.55 }, { "magicPower", 0.45 } },
            AssetPath("necklace-3")
        ),
        new(
            "necklace-4",
            "Rogue's Locket",
            "A locket filled with a lucky memento.",
            ItemType.Necklace,
            EquipmentSlot.Necklace,
            new() { { "luckPoints", 0.50 }, { "attackPower", 0.50 } },
            AssetPath("necklace-4")
        ),
    ];

    private static readonly TemplateData[] Belts =
    [
        new(
            "belt-1",
            "Stalwart Belt",
            "A thick belt that bolsters constitution.",
            ItemType.Belt,
            EquipmentSlot.Belt,
            new() { { "maxHp", 1.0 } },
            AssetPath("belt-1")
        ),
        new(
            "belt-2",
            "Ironclad Girdle",
            "A reinforced girdle that absorbs impacts.",
            ItemType.Belt,
            EquipmentSlot.Belt,
            new() { { "maxHp", 0.50 }, { "armorPoints", 0.50 } },
            AssetPath("belt-2")
        ),
        new(
            "belt-3",
            "Enchanted Sash",
            "A sash woven with protective enchantments.",
            ItemType.Belt,
            EquipmentSlot.Belt,
            new() { { "maxHp", 0.50 }, { "magicDefensePoints", 0.50 } },
            AssetPath("belt-3")
        ),
        new(
            "belt-4",
            "Skirmisher's Belt",
            "A light belt that allows quick pivots.",
            ItemType.Belt,
            EquipmentSlot.Belt,
            new() { { "maxHp", 0.50 }, { "speedPoints", 0.50 } },
            AssetPath("belt-4")
        ),
    ];

    // Usernames

    private static readonly string[] Usernames =
    [
        "ShadowDude",
        "Kralicek22",
        "xxxSNIPERxxx",
        "Trololo",
        "Frosta98",
        "Lidumil",
        "VoidHunterCZ",
        "ForTheEmperor",
        "PixelNomad",
        "Flamerr",
        "Gundren",
        "LamaKaja",
        "Whitesniff",
        "NocniLednicka",
        "Voxna",
        "Perin",
        "LadaHruska",
        "LunarWolf",
    ];
}
