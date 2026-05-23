namespace Scope.Domain.Entities.Monsters;

public class PremadeDungeon : BaseModel
{
    public required string Name { get; set; }
    public required string Description { get; set; }
    public int BackgroundImageIndex { get; set; }
}
