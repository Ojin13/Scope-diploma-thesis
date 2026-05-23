namespace Scope.Domain.Entities.Users;

public class User : BaseModel
{
    public required string UserName { get; set; }
    public required string Email { get; set; }
    public required bool IsAnonymous { get; set; }
    public string? ProfilePictureFilename { get; set; }
    public required string EncryptedEncryptionKey { get; set; }
    public required string HmacKey { get; set; }
    public int GoldAmount { get; set; }
    public int ExpAmount { get; set; }
    public int SilverAmount { get; set; }
    public int Armor { get; set; }
    public int Strength { get; set; }
    public int Intelligence { get; set; }
    public int Speed { get; set; }
    public int Luck { get; set; }
    public int Vitality { get; set; }
    public AvatarClass? AvatarClass { get; set; }

    public bool HasCompletedChecklist { get; set; }

    public OnboardingGender? Gender { get; set; }
    public int? BirthYear { get; set; }

    // Real life stats, range 0 to 100, computed on the client from habit logs.
    public int RealLifeStrength { get; set; } = 50;
    public int RealLifeIntelligence { get; set; } = 50;
    public int RealLifeSocial { get; set; } = 50;
    public int RealLifeVitality { get; set; } = 50;
    public int RealLifeClarity { get; set; } = 50;
    public int RealLifeCharisma { get; set; } = 50;
    public int RealLifeWillpower { get; set; } = 50;

    public DateTime? ResetAt { get; set; }
}
