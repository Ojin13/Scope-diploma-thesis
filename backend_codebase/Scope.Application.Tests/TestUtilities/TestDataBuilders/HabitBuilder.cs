using Scope.Domain.Entities.Habits;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class HabitBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string _userId = "user-1";
    private string _name = "Test Habit";
    private string _description = "Test Description";
    private bool _isBadHabit;
    private string? _premadeHabitId;
    private bool _isPublished;
    private string _unitId = Guid.NewGuid().ToString();
    private HabitCategoryType _categoryType = HabitCategoryType.Fitness;
    private string _iconCode = "0xe001";
    private DateTime _startDate = DefaultTimestamp;
    private DateTime? _endDate;
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;

    public HabitBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public HabitBuilder WithUserId(string userId)
    {
        _userId = userId;
        return this;
    }

    public HabitBuilder WithName(string name)
    {
        _name = name;
        return this;
    }

    public HabitBuilder WithDescription(string description)
    {
        _description = description;
        return this;
    }

    public HabitBuilder WithIsBadHabit(bool isBadHabit)
    {
        _isBadHabit = isBadHabit;
        return this;
    }

    public HabitBuilder WithPremadeHabitId(string? premadeHabitId)
    {
        _premadeHabitId = premadeHabitId;
        return this;
    }

    public HabitBuilder WithIsPublished(bool isPublished)
    {
        _isPublished = isPublished;
        return this;
    }

    public HabitBuilder WithUnitId(string unitId)
    {
        _unitId = unitId;
        return this;
    }

    public HabitBuilder WithCategoryType(HabitCategoryType categoryType)
    {
        _categoryType = categoryType;
        return this;
    }

    public HabitBuilder WithIconCode(string iconCode)
    {
        _iconCode = iconCode;
        return this;
    }

    public HabitBuilder WithStartDate(DateTime startDate)
    {
        _startDate = startDate;
        return this;
    }

    public HabitBuilder WithEndDate(DateTime? endDate)
    {
        _endDate = endDate;
        return this;
    }

    public HabitBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public HabitBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public HabitBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public Habit Build() =>
        new()
        {
            Id = _id,
            UserId = _userId,
            Name = _name,
            Description = _description,
            IsBadHabit = _isBadHabit,
            PremadeHabitId = _premadeHabitId,
            IsPublished = _isPublished,
            UnitId = _unitId,
            CategoryType = _categoryType,
            IconCode = _iconCode,
            StartDate = _startDate,
            EndDate = _endDate,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
        };
}
