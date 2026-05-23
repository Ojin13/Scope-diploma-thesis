using Scope.Domain.Entities.Users;

namespace Scope.Api.DTO.Leaderboard;

public record UserEquipmentResponseDto
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required int ExpAmount { get; init; }
    public AvatarClass? AvatarClass { get; init; }
    public string? ProfilePictureFilename { get; init; }
    public int Armor { get; init; }
    public int Strength { get; init; }
    public int Intelligence { get; init; }
    public int Speed { get; init; }
    public int Luck { get; init; }
    public int Vitality { get; init; }
    public int RealLifeStrength { get; init; }
    public int RealLifeIntelligence { get; init; }
    public int RealLifeSocial { get; init; }
    public int RealLifeVitality { get; init; }
    public int RealLifeClarity { get; init; }
    public int RealLifeCharisma { get; init; }
    public int RealLifeWillpower { get; init; }
    public required List<UserEquippedItemResponseDto> EquippedItems { get; init; }
}
