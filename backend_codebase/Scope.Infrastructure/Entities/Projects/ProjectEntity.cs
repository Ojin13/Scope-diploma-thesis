using System.ComponentModel.DataAnnotations;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Projects;

public class ProjectEntity : BaseEntity
{
    public required string UserId { get; set; }

    [MaxLength(2048)]
    public required string Name { get; set; }

    [MaxLength(4096)]
    public required string Description { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
}
