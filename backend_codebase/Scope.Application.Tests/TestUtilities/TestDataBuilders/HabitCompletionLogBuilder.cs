using Scope.Domain.Entities.Habits;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class HabitCompletionLogBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string _userId = "user-1";
    private string _habitId = Guid.NewGuid().ToString();
    private string _unitId = Guid.NewGuid().ToString();
    private string _intervalId = Guid.NewGuid().ToString();
    private DateTime _logTime = DefaultTimestamp;
    private double _logValue = 1.0;
    private string? _logNote;
    private int _gainedExperience = 10;
    private int _logPrice;
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;
    private bool _wonTimerBattle;

    public HabitCompletionLogBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public HabitCompletionLogBuilder WithUserId(string userId)
    {
        _userId = userId;
        return this;
    }

    public HabitCompletionLogBuilder WithHabitId(string habitId)
    {
        _habitId = habitId;
        return this;
    }

    public HabitCompletionLogBuilder WithUnitId(string unitId)
    {
        _unitId = unitId;
        return this;
    }

    public HabitCompletionLogBuilder WithIntervalId(string intervalId)
    {
        _intervalId = intervalId;
        return this;
    }

    public HabitCompletionLogBuilder WithLogTime(DateTime logTime)
    {
        _logTime = logTime;
        return this;
    }

    public HabitCompletionLogBuilder WithLogValue(double logValue)
    {
        _logValue = logValue;
        return this;
    }

    public HabitCompletionLogBuilder WithLogNote(string? logNote)
    {
        _logNote = logNote;
        return this;
    }

    public HabitCompletionLogBuilder WithGainedExperience(int xp)
    {
        _gainedExperience = xp;
        return this;
    }

    public HabitCompletionLogBuilder WithLogPrice(int logPrice)
    {
        _logPrice = logPrice;
        return this;
    }

    public HabitCompletionLogBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public HabitCompletionLogBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public HabitCompletionLogBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public HabitCompletionLogBuilder WithWonTimerBattle(bool wonTimerBattle)
    {
        _wonTimerBattle = wonTimerBattle;
        return this;
    }

    public HabitCompletionLog Build() =>
        new()
        {
            Id = _id,
            UserId = _userId,
            HabitId = _habitId,
            UnitId = _unitId,
            IntervalId = _intervalId,
            LogTime = _logTime,
            LogValue = _logValue,
            LogNote = _logNote,
            GainedExperience = _gainedExperience,
            LogPrice = _logPrice,
            WonTimerBattle = _wonTimerBattle,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
        };
}
