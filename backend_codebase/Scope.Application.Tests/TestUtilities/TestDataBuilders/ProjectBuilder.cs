using Scope.Domain.Entities.Projects;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class ProjectBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string _userId = "user-1";
    private string _name = "Test Project";
    private string _description = "Test Description";
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;

    public ProjectBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public ProjectBuilder WithUserId(string userId)
    {
        _userId = userId;
        return this;
    }

    public ProjectBuilder WithName(string name)
    {
        _name = name;
        return this;
    }

    public ProjectBuilder WithDescription(string description)
    {
        _description = description;
        return this;
    }

    public ProjectBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public ProjectBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public ProjectBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public Project Build() =>
        new()
        {
            Id = _id,
            UserId = _userId,
            Name = _name,
            Description = _description,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
        };
}
