using System.ComponentModel.DataAnnotations;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Arena;

public class ArenaFightEntity : BaseEntity
{
    [Required]
    public required string UserId { get; set; }

    [Required]
    public required string OpponentId { get; set; }

    public bool IsVictory { get; set; }

    public int NumberOfTurns { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual UserEntity? Opponent { get; set; }
}
