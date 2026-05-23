using Asp.Versioning;
using AutoMapper;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.KeyTransfer;
using Scope.Application.Handlers.KeyTransfer.CompleteKeyTransfer;
using Scope.Application.Handlers.KeyTransfer.CreateKeyTransfer;
using Scope.Application.Handlers.KeyTransfer.ValidateKeyTransfer;
using Scope.Application.Services;

namespace Scope.Api.Controllers.KeyTransfer;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/key-transfer")]
public class KeyTransferController(
    IMediator mediator,
    IMapper mapper,
    ICurrentUserService currentUserService
) : ControllerBase
{
    [HttpPost("create")]
    [ProducesResponseType(typeof(CreateKeyTransferResponseDto), 200)]
    [ProducesResponseType(401)]
    [ProducesResponseType(404)]
    public async Task<ActionResult<CreateKeyTransferResponseDto>> CreateTransferSession()
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = new CreateKeyTransferCommand { UserId = userId };

        var result = await mediator.Send(command);
        var response = mapper.Map<CreateKeyTransferResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("validate")]
    [ProducesResponseType(typeof(ValidateKeyTransferResponseDto), 200)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<ValidateKeyTransferResponseDto>> ValidateTransferToken(
        [FromBody] ValidateKeyTransferRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = new ValidateKeyTransferCommand { Token = requestDto.Token, UserId = userId };

        var result = await mediator.Send(command);
        var response = mapper.Map<ValidateKeyTransferResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("complete")]
    [ProducesResponseType(typeof(CompleteKeyTransferResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    [ProducesResponseType(403)]
    [ProducesResponseType(404)]
    public async Task<ActionResult<CompleteKeyTransferResponseDto>> CompleteTransfer(
        [FromBody] CompleteKeyTransferRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = new CompleteKeyTransferCommand { Token = requestDto.Token, UserId = userId };

        var result = await mediator.Send(command);
        var response = mapper.Map<CompleteKeyTransferResponseDto>(result);

        return Ok(response);
    }
}
