using Asp.Versioning;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Achievements;
using Scope.Application.Handlers.GetAchievementUnlockPercentages;

namespace Scope.Api.Controllers.Achievements;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/achievements")]
public class AchievementsController(IMediator mediator) : ControllerBase
{
    [HttpGet("unlock-percentages")]
    [ProducesResponseType(typeof(List<AchievementUnlockPercentageDto>), 200)]
    public async Task<ActionResult<List<AchievementUnlockPercentageDto>>> GetUnlockPercentages()
    {
        var result = await mediator.Send(new GetAchievementUnlockPercentagesQuery());

        var response = result
            .Percentages.Select(p => new AchievementUnlockPercentageDto
            {
                AchievementDefinitionId = p.AchievementDefinitionId,
                UnlockPercentage = p.UnlockPercentage,
            })
            .ToList();

        return Ok(response);
    }
}
