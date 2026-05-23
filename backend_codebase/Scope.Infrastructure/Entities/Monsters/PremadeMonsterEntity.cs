using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Monsters;

namespace Scope.Infrastructure.Entities.Monsters;

public class PremadeMonsterEntity : BaseEntity
{
    [MaxLength(512)]
    public required string Name { get; set; }

    [MaxLength(4096)]
    public required string Description { get; set; }

    public MonsterClassType MonsterClass { get; set; }
    public required int ArmorWeight { get; set; }
    public required int StrengthWeight { get; set; }
    public required int IntelligenceWeight { get; set; }
    public required int SpeedWeight { get; set; }
    public required int LuckWeight { get; set; }
    public required int VitalityWeight { get; set; }

    [MaxLength(1024)]
    public required string ImagePath { get; set; }

    [MaxLength(1024)]
    public string? IconPath { get; set; }

    [MaxLength(256)]
    public string? Element { get; set; }
}
