namespace Scope.Domain.Entities.Monsters;

public class PremadeMonster : BaseModel
{
    public required string Name { get; set; }
    public required string Description { get; set; }
    public MonsterClassType MonsterClass { get; set; }
    public required int ArmorWeight { get; set; }
    public required int StrengthWeight { get; set; }
    public required int IntelligenceWeight { get; set; }
    public required int SpeedWeight { get; set; }
    public required int LuckWeight { get; set; }
    public required int VitalityWeight { get; set; }
    public required string ImagePath { get; set; }
    public string? IconPath { get; set; }
    public string? Element { get; set; }
}
