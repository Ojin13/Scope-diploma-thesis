using System.ComponentModel.DataAnnotations;

namespace Scope.Infrastructure.Entities.Monsters;

public class PremadeDungeonEntity : BaseEntity
{
    [MaxLength(512)]
    public required string Name { get; set; }

    [MaxLength(4096)]
    public required string Description { get; set; }

    public int BackgroundImageIndex { get; set; }
}
