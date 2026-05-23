using Scope.Domain.Entities.Habits;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class HabitUnitBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string? _userId = "user-1";
    private string _name = "Test Unit";
    private UnitType _unitType = UnitType.Times;
    private bool _isGlobal;
    private bool _isArchived;
    private bool _isTemplate;
    private bool _isClonedFromPremade;
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;

    public HabitUnitBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public HabitUnitBuilder WithUserId(string? userId)
    {
        _userId = userId;
        return this;
    }

    public HabitUnitBuilder WithName(string name)
    {
        _name = name;
        return this;
    }

    public HabitUnitBuilder WithUnitType(UnitType unitType)
    {
        _unitType = unitType;
        return this;
    }

    public HabitUnitBuilder WithIsGlobal(bool isGlobal)
    {
        _isGlobal = isGlobal;
        return this;
    }

    public HabitUnitBuilder WithIsArchived(bool isArchived)
    {
        _isArchived = isArchived;
        return this;
    }

    public HabitUnitBuilder WithIsTemplate(bool isTemplate)
    {
        _isTemplate = isTemplate;
        return this;
    }

    public HabitUnitBuilder AsClonedFromPremade()
    {
        _isClonedFromPremade = true;
        return this;
    }

    public HabitUnitBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public HabitUnitBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public HabitUnitBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public HabitUnit Build() =>
        new()
        {
            Id = _id,
            UserId = _userId,
            Name = _name,
            UnitType = _unitType,
            IsGlobal = _isGlobal,
            IsArchived = _isArchived,
            IsTemplate = _isTemplate,
            IsClonedFromPremade = _isClonedFromPremade,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
        };
}
