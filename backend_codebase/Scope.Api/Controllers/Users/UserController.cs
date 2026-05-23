using Asp.Versioning;
using AutoMapper;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Users;
using Scope.Application.DataContracts;
using Scope.Application.Handlers.CreateUser;
using Scope.Application.Handlers.DeleteUser;
using Scope.Application.Handlers.GetUserById;
using Scope.Application.Handlers.ResetUser;
using Scope.Application.Handlers.SelectAvatarClass;
using Scope.Application.Handlers.Users.GetBatchUsers;
using Scope.Application.Handlers.Users.GetCurrentUser;
using Scope.Application.Handlers.Users.GetEncryptedEncryptionKey;
using Scope.Application.Handlers.Users.GetHmacKey;
using Scope.Application.Handlers.Users.UpdateEncryptedEncryptionKey;
using Scope.Application.Services;

namespace Scope.Api.Controllers.Users;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/users")]
public class UserController(
    IMediator mediator,
    IMapper mapper,
    ICurrentUserService currentUserService
) : ControllerBase
{
    [HttpPost("create")]
    [AllowAnonymous]
    [ProducesResponseType(typeof(CreateUserResponseDto), 200)]
    public async Task<ActionResult<CreateUserResponseDto>> CreateUser(
        [FromBody] CreateUserRequestDto requestDto
    )
    {
        var command = mapper.Map<CreateUserCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<CreateUserResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("batch")]
    [ProducesResponseType(typeof(GetBatchUsersResponseDto), 200)]
    public async Task<ActionResult<GetBatchUsersResponseDto>> GetBatchUsers(
        [FromBody] GetBatchUsersRequestDto requestDto
    )
    {
        var query = new GetBatchUsersQuery { UserIds = requestDto.UserIds };
        var result = await mediator.Send(query);
        var response = mapper.Map<GetBatchUsersResponseDto>(result);

        return Ok(response);
    }

    [HttpGet("{id}")]
    [ProducesResponseType(typeof(UserData), 200)]
    public async Task<ActionResult<UserData>> GetUserById(string id)
    {
        var query = new GetUserByIdQuery { UserId = id };

        var result = await mediator.Send(query);
        var response = mapper.Map<UserData>(result);

        return Ok(response);
    }

    [HttpGet("current")]
    [ProducesResponseType(typeof(UserData), 200)]
    public async Task<ActionResult<UserData>> GetCurrentUser()
    {
        var result = await mediator.Send(new GetCurrentUserQuery());
        var response = mapper.Map<UserData>(result);

        return Ok(response);
    }

    [HttpPut("current/avatar-class")]
    [ProducesResponseType(204)]
    public async Task<ActionResult> SelectAvatarClass(
        [FromBody] SelectAvatarClassRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = new SelectAvatarClassCommand
        {
            UserId = userId,
            AvatarClass = requestDto.AvatarClass,
            Armor = requestDto.Armor,
            Strength = requestDto.Strength,
            Intelligence = requestDto.Intelligence,
            Speed = requestDto.Speed,
            Luck = requestDto.Luck,
            Vitality = requestDto.Vitality,
        };

        await mediator.Send(command);
        return NoContent();
    }

    [HttpGet("encrypted-encryption-key")]
    [ProducesResponseType(typeof(GetEncryptedEncryptionKeyResponseDto), 200)]
    public async Task<
        ActionResult<GetEncryptedEncryptionKeyResponseDto>
    > GetEncryptedEncryptionKey()
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var query = new GetEncryptedEncryptionKeyQuery { UserId = userId };

        var result = await mediator.Send(query);

        return Ok(
            new GetEncryptedEncryptionKeyResponseDto
            {
                EncryptedEncryptionKey = result.EncryptedEncryptionKey,
            }
        );
    }

    [HttpGet("hmac-key")]
    [ProducesResponseType(typeof(GetHmacKeyResponseDto), 200)]
    public async Task<ActionResult<GetHmacKeyResponseDto>> GetHmacKey()
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var query = new GetHmacKeyQuery { UserId = userId };

        var result = await mediator.Send(query);

        return Ok(new GetHmacKeyResponseDto { HmacKey = result.HmacKey });
    }

    [HttpPut("encrypted-encryption-key")]
    [ProducesResponseType(200)]
    public async Task<ActionResult> UpdateEncryptedEncryptionKey(
        [FromBody] UpdateEncryptedEncryptionKeyRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = new UpdateEncryptedEncryptionKeyCommand
        {
            UserId = userId,
            EncryptedEncryptionKey = requestDto.EncryptedEncryptionKey,
        };

        await mediator.Send(command);
        return Ok();
    }

    [HttpDelete("current")]
    [ProducesResponseType(typeof(DeleteAccountResponseDto), 200)]
    [ProducesResponseType(401)]
    [ProducesResponseType(404)]
    public async Task<ActionResult<DeleteAccountResponseDto>> DeleteCurrentUser()
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = new DeleteUserCommand { UserId = userId };

        var result = await mediator.Send(command);

        return Ok(new DeleteAccountResponseDto { Success = result.Success });
    }

    [HttpPost("current/reset")]
    [ProducesResponseType(typeof(ResetAccountResponseDto), 200)]
    [ProducesResponseType(401)]
    [ProducesResponseType(404)]
    public async Task<ActionResult<ResetAccountResponseDto>> ResetCurrentUser()
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = new ResetUserCommand { UserId = userId };

        var result = await mediator.Send(command);

        return Ok(
            new ResetAccountResponseDto { Success = result.Success, ResetAtUtc = result.ResetAtUtc }
        );
    }
}
