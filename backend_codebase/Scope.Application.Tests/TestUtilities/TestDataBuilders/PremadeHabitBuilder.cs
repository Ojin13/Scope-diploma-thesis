using Scope.Domain.Entities.Habits;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class PremadeHabitBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string _name = "Test Habit";
    private string _description = "Test Description";
    private bool _isBadHabit;
    private UnitType _acceptedUnitType = UnitType.Times;
    private string _unitId = Guid.NewGuid().ToString();
    private string _intervalId = Guid.NewGuid().ToString();
    private HabitCategoryType _categoryType = HabitCategoryType.Fitness;
    private string _iconCode = "0xe001";
    private string? _bannerImageLocalPath;
    private string? _customBannerImageFilename;
    private int _numberOfUsers;
    private bool _isArchived;
    private string? _authorId = "user-1";
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;
    private int? _statStrength;
    private int? _statIntelligence;
    private int? _statSocial;
    private int? _statVitality;
    private int? _statClarity;
    private int? _statCharisma;
    private int? _statWillpower;

    public PremadeHabitBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public PremadeHabitBuilder WithName(string name)
    {
        _name = name;
        return this;
    }

    public PremadeHabitBuilder WithDescription(string description)
    {
        _description = description;
        return this;
    }

    public PremadeHabitBuilder WithIsBadHabit(bool isBadHabit)
    {
        _isBadHabit = isBadHabit;
        return this;
    }

    public PremadeHabitBuilder WithAcceptedUnitType(UnitType unitType)
    {
        _acceptedUnitType = unitType;
        return this;
    }

    public PremadeHabitBuilder WithUnitId(string unitId)
    {
        _unitId = unitId;
        return this;
    }

    public PremadeHabitBuilder WithIntervalId(string intervalId)
    {
        _intervalId = intervalId;
        return this;
    }

    public PremadeHabitBuilder WithCategoryType(HabitCategoryType categoryType)
    {
        _categoryType = categoryType;
        return this;
    }

    public PremadeHabitBuilder WithIconCode(string iconCode)
    {
        _iconCode = iconCode;
        return this;
    }

    public PremadeHabitBuilder WithBannerImageLocalPath(string? bannerImageLocalPath)
    {
        _bannerImageLocalPath = bannerImageLocalPath;
        return this;
    }

    public PremadeHabitBuilder WithCustomBannerImageFilename(string? filename)
    {
        _customBannerImageFilename = filename;
        return this;
    }

    public PremadeHabitBuilder WithNumberOfUsers(int numberOfUsers)
    {
        _numberOfUsers = numberOfUsers;
        return this;
    }

    public PremadeHabitBuilder WithIsArchived(bool isArchived)
    {
        _isArchived = isArchived;
        return this;
    }

    public PremadeHabitBuilder WithAuthorId(string? authorId)
    {
        _authorId = authorId;
        return this;
    }

    public PremadeHabitBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public PremadeHabitBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public PremadeHabitBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public PremadeHabitBuilder WithStats(
        int? strength = null,
        int? intelligence = null,
        int? social = null,
        int? vitality = null,
        int? clarity = null,
        int? charisma = null,
        int? willpower = null
    )
    {
        _statStrength = strength;
        _statIntelligence = intelligence;
        _statSocial = social;
        _statVitality = vitality;
        _statClarity = clarity;
        _statCharisma = charisma;
        _statWillpower = willpower;
        return this;
    }

    public PremadeHabit Build() =>
        new()
        {
            Id = _id,
            Name = _name,
            Description = _description,
            IsBadHabit = _isBadHabit,
            AcceptedUnitType = _acceptedUnitType,
            UnitId = _unitId,
            IntervalId = _intervalId,
            CategoryType = _categoryType,
            IconCode = _iconCode,
            BannerImageLocalPath = _bannerImageLocalPath,
            CustomBannerImageFilename = _customBannerImageFilename,
            NumberOfUsers = _numberOfUsers,
            IsArchived = _isArchived,
            IsGoalExclusive = false,
            AuthorId = _authorId,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
            StatStrength = _statStrength,
            StatIntelligence = _statIntelligence,
            StatSocial = _statSocial,
            StatVitality = _statVitality,
            StatClarity = _statClarity,
            StatCharisma = _statCharisma,
            StatWillpower = _statWillpower,
        };
}
