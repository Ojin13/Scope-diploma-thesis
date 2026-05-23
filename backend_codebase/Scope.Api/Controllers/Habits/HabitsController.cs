using Asp.Versioning;
using AutoMapper;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Habits;
using Scope.Application.DataContracts;
using Scope.Application.Handlers.ArchivePublishedHabit;
using Scope.Application.Handlers.GetAllCustomPremadeHabits;
using Scope.Application.Handlers.GetPremadeHabitById;
using Scope.Application.Handlers.PublishHabit;
using Scope.Application.Handlers.UpdatePublishedHabit;
using Scope.Application.Services;

namespace Scope.Api.Controllers.Habits;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/habits")]
public class HabitsController(
    IMediator mediator,
    ICurrentUserService currentUserService,
    IMapper mapper
) : ControllerBase
{
    [HttpPost("publish")]
    [ProducesResponseType(typeof(PublishHabitResponseDto), 200)]
    [ProducesResponseType(401)]
    [ProducesResponseType(400)]
    public async Task<ActionResult<PublishHabitResponseDto>> PublishHabit(
        [FromBody] PublishHabitRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;

        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized("User ID not found");
        }

        var command = mapper.Map<PublishHabitCommand>(requestDto);
        command = command with { UserId = userId };

        var result = await mediator.Send(command);

        var response = mapper.Map<PublishHabitResponseDto>(result);

        return Ok(response);
    }

    [HttpGet("premade/{id}")]
    [ProducesResponseType(typeof(GetPremadeHabitByIdResponseDto), 200)]
    [ProducesResponseType(404)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<GetPremadeHabitByIdResponseDto>> GetPremadeHabitById(string id)
    {
        var command = new GetPremadeHabitByIdQuery { PremadeHabitId = id };
        var result = await mediator.Send(command);

        if (result == null)
        {
            return NotFound($"Premade habit with ID '{id}' not found");
        }

        var response = new GetPremadeHabitByIdResponseDto
        {
            PremadeHabit = mapper.Map<PremadeHabitData>(result.PremadeHabit),
            Unit = mapper.Map<HabitUnitData>(result.Unit),
            Interval = mapper.Map<HabitIntervalData>(result.Interval),
        };

        return Ok(response);
    }

    [HttpGet("premade/custom")]
    [ProducesResponseType(typeof(GetAllCustomPremadeHabitsResponseDto), 200)]
    [ProducesResponseType(401)]
    public async Task<
        ActionResult<GetAllCustomPremadeHabitsResponseDto>
    > GetAllCustomPremadeHabits()
    {
        var query = new GetAllCustomPremadeHabitsQuery();
        var result = await mediator.Send(query);

        var response = mapper.Map<GetAllCustomPremadeHabitsResponseDto>(result);
        return Ok(response);
    }

    [HttpPut("premade/custom")]
    [ProducesResponseType(typeof(UpdatePublishedHabitResponseDto), 200)]
    [ProducesResponseType(401)]
    [ProducesResponseType(403)]
    [ProducesResponseType(404)]
    public async Task<ActionResult<UpdatePublishedHabitResponseDto>> UpdatePublishedHabit(
        [FromBody] UpdatePublishedHabitRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;

        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized("User ID not found");
        }

        var command = mapper.Map<UpdatePublishedHabitCommand>(requestDto);
        command = command with { UserId = userId };

        var result = await mediator.Send(command);

        var response = mapper.Map<UpdatePublishedHabitResponseDto>(result);
        return Ok(response);
    }

    [HttpDelete("premade/custom/{id}")]
    [ProducesResponseType(typeof(ArchivePublishedHabitResponseDto), 200)]
    [ProducesResponseType(401)]
    [ProducesResponseType(403)]
    [ProducesResponseType(404)]
    public async Task<ActionResult<ArchivePublishedHabitResponseDto>> ArchivePublishedHabit(
        string id
    )
    {
        var userId = currentUserService.UserId;

        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized("User ID not found");
        }

        var command = new ArchivePublishedHabitCommand { UserId = userId, PremadeHabitId = id };

        var result = await mediator.Send(command);

        var response = mapper.Map<ArchivePublishedHabitResponseDto>(result);
        return Ok(response);
    }
}
