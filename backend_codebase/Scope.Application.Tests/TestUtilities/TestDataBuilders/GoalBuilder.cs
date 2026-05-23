using Scope.Domain.Entities.Goals;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class GoalBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string _userId = "user-1";
    private string _name = "Test Goal";
    private string _description = "Test Description";
    private string _timePeriodId = Guid.NewGuid().ToString();
    private GoalCategoryType _categoryType = GoalCategoryType.Fitness;
    private bool _isCompleted;
    private DateTime _started = DefaultTimestamp;
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted = false;

    public GoalBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public GoalBuilder WithUserId(string userId)
    {
        _userId = userId;
        return this;
    }

    public GoalBuilder WithIsCompleted(bool isCompleted)
    {
        _isCompleted = isCompleted;
        return this;
    }

    public Goal Build() =>
        new()
        {
            Id = _id,
            UserId = _userId,
            Name = _name,
            Description = _description,
            TimePeriodId = _timePeriodId,
            CategoryType = _categoryType,
            IsCompleted = _isCompleted,
            Started = _started,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
        };
}
