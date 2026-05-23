using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Users;

namespace Scope.Application.DataContracts;

public record UserData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required string Email { get; init; }
    public required bool IsAnonymous { get; init; }
    public string? ProfilePictureFilename { get; init; }

    // Carries the value from POST /users/create into the handler only.
    // SyncMappingProfile strips it on every read path via the Ignore mapping;
    // the client reads the key from /users/encrypted-encryption-key.
    public string? EncryptedEncryptionKey { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
    public int GoldAmount { get; init; }
    public int ExpAmount { get; init; }
    public int SilverAmount { get; init; }
    public int Armor { get; init; }
    public int Strength { get; init; }
    public int Intelligence { get; init; }
    public int Speed { get; init; }
    public int Luck { get; init; }
    public int Vitality { get; init; }
    public AvatarClass? AvatarClass { get; init; }
    public int RealLifeStrength { get; init; } = 50;
    public int RealLifeIntelligence { get; init; } = 50;
    public int RealLifeSocial { get; init; } = 50;
    public int RealLifeVitality { get; init; } = 50;
    public int RealLifeClarity { get; init; } = 50;
    public int RealLifeCharisma { get; init; } = 50;
    public int RealLifeWillpower { get; init; } = 50;
    public bool HasCompletedChecklist { get; init; }
    public OnboardingGender? Gender { get; init; }
    public int? BirthYear { get; init; }
}
