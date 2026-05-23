using Scope.Domain.Entities.Habits;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class HabitIntervalBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string? _userId;
    private string? _habitId;
    private GoalIntervalType _goalIntervalType = GoalIntervalType.PerDay;
    private ShowHabitIntervalType _showHabitIntervalType = ShowHabitIntervalType.Daily;
    private string _showHabitOnDays = "1111111";
    private DateTime _startDate = DefaultTimestamp;
    private DateTime? _endDate;
    private double _completionGoal = 1.0;
    private bool _isGlobal;
    private string _habitUnitId = Guid.NewGuid().ToString();
    private string _goalUnitId = Guid.NewGuid().ToString();
    private bool _isTemplate;
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;

    public HabitIntervalBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public HabitIntervalBuilder WithUserId(string? userId)
    {
        _userId = userId;
        return this;
    }

    public HabitIntervalBuilder WithHabitId(string? habitId)
    {
        _habitId = habitId;
        return this;
    }

    public HabitIntervalBuilder WithGoalIntervalType(GoalIntervalType type)
    {
        _goalIntervalType = type;
        return this;
    }

    public HabitIntervalBuilder WithShowHabitIntervalType(ShowHabitIntervalType type)
    {
        _showHabitIntervalType = type;
        return this;
    }

    public HabitIntervalBuilder WithShowHabitOnDays(string days)
    {
        _showHabitOnDays = days;
        return this;
    }

    public HabitIntervalBuilder WithStartDate(DateTime startDate)
    {
        _startDate = startDate;
        return this;
    }

    public HabitIntervalBuilder WithEndDate(DateTime? endDate)
    {
        _endDate = endDate;
        return this;
    }

    public HabitIntervalBuilder WithCompletionGoal(double goal)
    {
        _completionGoal = goal;
        return this;
    }

    public HabitIntervalBuilder WithIsGlobal(bool isGlobal)
    {
        _isGlobal = isGlobal;
        return this;
    }

    public HabitIntervalBuilder WithHabitUnitId(string unitId)
    {
        _habitUnitId = unitId;
        return this;
    }

    public HabitIntervalBuilder WithGoalUnitId(string unitId)
    {
        _goalUnitId = unitId;
        return this;
    }

    public HabitIntervalBuilder AsTemplate()
    {
        _isTemplate = true;
        return this;
    }

    public HabitIntervalBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public HabitIntervalBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public HabitIntervalBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public HabitInterval Build() =>
        new()
        {
            Id = _id,
            UserId = _userId,
            HabitId = _habitId,
            GoalIntervalType = _goalIntervalType,
            ShowHabitIntervalType = _showHabitIntervalType,
            ShowHabitOnDays = _showHabitOnDays,
            StartDate = _startDate,
            EndDate = _endDate,
            CompletionGoal = _completionGoal,
            IsGlobal = _isGlobal,
            HabitUnitId = _habitUnitId,
            GoalUnitId = _goalUnitId,
            IsTemplate = _isTemplate,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
        };
}
