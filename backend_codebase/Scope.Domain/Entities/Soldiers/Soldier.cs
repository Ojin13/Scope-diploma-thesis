namespace Scope.Domain.Entities.Soldiers;

public class Soldier : BaseModel
{
    public required string UserId { get; set; }
    public required string HabitId { get; set; }
    public required string Name { get; set; }
    public required SoldierClassType SoldierClass { get; set; }
    public required int Armor { get; set; }
    public required int Strength { get; set; }
    public required int Intelligence { get; set; }
    public required int Speed { get; set; }
    public required int Luck { get; set; }
    public required int Vitality { get; set; }
}
