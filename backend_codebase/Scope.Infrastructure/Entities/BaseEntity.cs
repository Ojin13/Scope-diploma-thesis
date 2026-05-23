using System.ComponentModel.DataAnnotations;

namespace Scope.Infrastructure.Entities;

public abstract class BaseEntity
{
    [Key]
    public required string Id { get; set; }

    public required DateTime CreatedAt { get; set; }

    public required DateTime UpdatedAt { get; set; }

    public required bool IsDeleted { get; set; }
}
