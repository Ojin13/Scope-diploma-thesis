using Asp.Versioning;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Options;
using Scope.Api.DTO.Admin;
using Scope.Application.Handlers.Admin.GrantItem;
using Scope.Domain;
using Scope.Domain.Exceptions;
using Scope.Infrastructure.Configuration;

namespace Scope.Api.Controllers.Admin;

// Admin endpoints gated by password in the body.
[ApiController]
[AllowAnonymous]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/admin")]
public class AdminController(IMediator mediator, IOptions<AdminSettings> adminSettings)
    : ControllerBase
{
    private readonly AdminSettings _adminSettings = adminSettings.Value;

    [HttpPost("users/{userId}/items")]
    [ProducesResponseType(typeof(AdminGrantItemResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    [ProducesResponseType(404)]
    [ProducesResponseType(409)]
    public async Task<ActionResult<AdminGrantItemResponseDto>> GrantItem(
        string userId,
        [FromBody] AdminGrantItemRequestDto requestDto
    )
    {
        AuthorizeAdmin(requestDto.Password);

        var command = new AdminGrantItemCommand
        {
            UserId = userId,
            Name = requestDto.Name,
            Description = requestDto.Description,
            ImagePath = requestDto.ImagePath,
            ImageUrl = requestDto.ImageUrl,
            ItemType = requestDto.ItemType,
            Rarity = requestDto.Rarity,
            ItemLevel = requestDto.ItemLevel,
            BuyPrice = requestDto.BuyPrice,
            BaseStats = requestDto.BaseStats,
            BonusStats = requestDto.BonusStats,
        };

        var result = await mediator.Send(command);

        return Ok(
            new AdminGrantItemResponseDto
            {
                ItemInstanceId = result.ItemInstanceId,
                InventoryEntryId = result.InventoryEntryId,
            }
        );
    }

    private void AuthorizeAdmin(string providedPassword)
    {
        if (string.IsNullOrEmpty(_adminSettings.Password))
        {
            throw new DomainException(
                "Admin endpoint is not configured",
                503,
                ErrorCodes.Forbidden
            );
        }

        if (providedPassword != _adminSettings.Password)
        {
            throw new DomainException("Invalid admin password", 401, ErrorCodes.Unauthorized);
        }
    }
}
