namespace Scope.Domain.Entities;

public abstract class BaseModel
{
    public required string Id { get; set; }
    public required DateTime CreatedAt { get; set; }
    public required DateTime UpdatedAt { get; set; }
    public required bool IsDeleted { get; set; }
}
