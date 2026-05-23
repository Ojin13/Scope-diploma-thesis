namespace Scope.Api.DTO.Habits;

public record ArchivePublishedHabitRequestDto
{
    public required string PremadeHabitId { get; init; }
}

public record ArchivePublishedHabitResponseDto;
