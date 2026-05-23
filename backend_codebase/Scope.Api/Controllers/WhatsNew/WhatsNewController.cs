using Asp.Versioning;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.WhatsNew;
using Scope.Application.Handlers.GetWhatsNewItems;

namespace Scope.Api.Controllers.WhatsNew;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/whats-new")]
public class WhatsNewController(IMediator mediator) : ControllerBase
{
    // Anonymous so the home page indicator can load before sign in.
    [HttpGet]
    [AllowAnonymous]
    [ProducesResponseType(typeof(GetWhatsNewItemsResponseDto), 200)]
    public async Task<ActionResult<GetWhatsNewItemsResponseDto>> GetWhatsNewItems()
    {
        var result = await mediator.Send(new GetWhatsNewItemsQuery());
        return Ok(new GetWhatsNewItemsResponseDto { Items = result.Items });
    }
}
