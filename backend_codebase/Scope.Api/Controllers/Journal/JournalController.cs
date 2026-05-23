using Asp.Versioning;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Journal;
using Scope.Application.Handlers.AnalyzeJournalEntryStats;
using Scope.Application.Services;

namespace Scope.Api.Controllers.Journal;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/journal")]
public class JournalController(IMediator mediator, ICurrentUserService currentUserService)
    : ControllerBase
{
    [HttpPost("{journalEntryId}/analyze-stats")]
    [ProducesResponseType(typeof(AnalyzeJournalEntryStatsResponseDto), 200)]
    [ProducesResponseType(401)]
    [ProducesResponseType(400)]
    [ProducesResponseType(409)]
    public async Task<ActionResult<AnalyzeJournalEntryStatsResponseDto>> AnalyzeJournalEntryStats(
        string journalEntryId,
        [FromBody] AnalyzeJournalEntryStatsRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;

        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized("User ID not found");
        }

        var command = new AnalyzeJournalEntryStatsCommand
        {
            UserId = userId,
            JournalEntryId = journalEntryId,
            Headline = requestDto.Headline,
            Content = requestDto.Content,
        };

        var result = await mediator.Send(command);

        return Ok(
            new AnalyzeJournalEntryStatsResponseDto
            {
                GainedStrength = result.GainedStrength,
                GainedIntelligence = result.GainedIntelligence,
                GainedSocial = result.GainedSocial,
                GainedVitality = result.GainedVitality,
                GainedClarity = result.GainedClarity,
                AiAnalyzedAtUtc = result.AiAnalyzedAtUtc,
                Outcome = result.Outcome,
                TotalNetChange = result.TotalNetChange,
            }
        );
    }
}
