using Asp.Versioning;
using AutoMapper;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Events;
using Scope.Application.Handlers.UploadUserEvents;
using Scope.Application.Services;

namespace Scope.Api.Controllers.Events;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/events")]
public class EventsController(
    IMediator mediator,
    IMapper mapper,
    ICurrentUserService currentUserService
) : ControllerBase
{
    [HttpPost("upload")]
    [ProducesResponseType(typeof(UploadUserEventsResponseDto), 200)]
    public async Task<ActionResult<UploadUserEventsResponseDto>> UploadUserEvents(
        [FromBody] UploadUserEventsRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = new UploadUserEventsCommand
        {
            UserId = userId,
            Events = mapper.Map<List<UserEventData>>(requestDto.Events),
        };

        var result = await mediator.Send(command);

        var response = new UploadUserEventsResponseDto { ConfirmedIds = result.ConfirmedIds };

        return Ok(response);
    }
}
