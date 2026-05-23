namespace Scope.Domain.Entities.Projects;

public class Project : BaseModel
{
    public required string UserId { get; set; }
    public required string Name { get; set; }
    public required string Description { get; set; }
}
